import csv
import sys
from math import exp, sqrt
from pathlib import Path

import bpy
from mathutils import Quaternion, Vector
from mathutils.geometry import intersect_line_line


DT = 1 / 120
DOWN = Vector((0, 0, -1))
CLIPS = {'idle': 72, 'run': 24, 'jump': 42, 'turn': 21}


def nearest(point, a, ab):
    t = min(1., max(0., (point - a).dot(ab) / ab.length_squared))
    return a + t * ab


def distance(head, tip, a, ab):
    link = tip - head
    closest = intersect_line_line(head, tip, a, a + ab)
    if closest:
        left, right = closest
        if 0 <= (left - head).dot(link) <= link.length_squared and 0 <= (right - a).dot(ab) <= ab.length_squared:
            return (left - right).length
    return min((head - nearest(head, a, ab)).length, (tip - nearest(tip, a, ab)).length,
               (a - nearest(a, head, link)).length, (a + ab - nearest(a + ab, head, link)).length)


def contact(head, point, length, radius, half_span, capsules):
    point = head + (point - head).normalized() * length
    for _ in range(8):
        clear = True
        for a, ab, r in capsules:
            center = nearest(point, a, ab)
            separation = (r + radius) ** 2 + half_span ** 2
            if (point - center).length_squared >= separation - 1e-7:
                continue
            normal = center - head
            distance = normal.length
            normal.normalize()
            along = (distance ** 2 + length ** 2 - separation) / (2 * distance)
            along = max(-length, min(length, along))
            lateral = point - head
            lateral -= normal * lateral.dot(normal)
            point = head + normal * along + lateral.normalized() * sqrt(length ** 2 - along ** 2)
            clear = False
        if clear:
            break
    return point


class Trial:
    def __init__(self):
        self.scene = bpy.context.scene
        self.rig = self.scene.objects['Courier']
        self.mesh = self.scene.objects['Kite']
        self.graph = bpy.context.evaluated_depsgraph_get()
        for track in self.rig.animation_data.nla_tracks:
            track.mute = True
        bones = self.rig.pose.bones
        self.links = [b for b in bones if 'spring' in b]
        self.solid = [b for b in bones if 'capsule' in b]
        assert len(bones) == 32 and len(self.links) == 19 and len(self.solid) == 5
        self.local = {b.name: b.parent.bone.matrix_local.inverted() @ b.bone.matrix_local for b in self.links}
        self.half_span = max(Vector(b['spring']['tip']).length for b in self.links if b['spring']['collide']) / 2
        self.samples = {}
        for b in self.links:
            assert b.name.startswith('spring_')
            if b.parent in self.links:
                delta = self.local[b.name].translation - Vector(b.parent['spring']['tip'])
                assert delta.length < .00001, (b.name, delta)
            group = self.mesh.vertex_groups[b.name].index
            weights = [(g.weight, v.index) for v in self.mesh.data.vertices for g in v.groups if g.group == group]
            assert weights and max(weights)[0] > .4
            if not b['spring']['collide']:
                assert len(set(w for w, i in weights)) >= 8
                self.samples[b.name] = max(weights)[1]
        assert len(self.samples) == 4

    def start(self, clip):
        action = bpy.data.actions[clip]
        assert tuple(action.frame_range) == (0, CLIPS[clip])
        anim = self.rig.animation_data
        anim.action = action
        anim.action_slot = action.slots[0]
        self.state = {}
        self.penetration = {}
        self.reset()
        self.scene.frame_set(0)
        for _ in range(60):
            self.step()

    def reset(self):
        for b in self.links:
            b.rotation_quaternion = Quaternion()
        self.graph.update()

    def capsules(self):
        colliders = []
        for b in self.solid:
            c = b['capsule']
            a = b.matrix @ Vector(c['a'])
            ab = b.matrix @ Vector(c['b']) - a
            colliders.append((a, ab, c['radius']))
        return colliders

    def step(self):
        capsules = self.capsules()
        animated, solved = {}, {}
        for b in self.links:
            key = b.name
            spring = b['spring']
            animated[key] = animated.get(b.parent.name, b.parent.matrix) @ self.local[key]
            base = solved.get(b.parent.name, b.parent.matrix) @ self.local[key]
            tip = Vector(spring['tip'])
            head, target = base.translation, animated[key] @ tip
            last, old, prev_target = self.state.get(key, (target, target, target))
            drive = target - prev_target
            velocity = drive + (last - old - drive) * exp(-spring['damping'] * DT)
            accel = (target - last) * spring['stiffness'] + DOWN * spring['gravity']
            point = last + velocity + accel * DT ** 2
            axis = base.to_3x3() @ tip
            turn = axis.rotation_difference(point - head)
            if turn.angle > spring['limit']:
                point = head + Quaternion(turn.axis, spring['limit']) @ axis
            radius = spring['radius']
            if spring['collide']:
                point = contact(head, point, tip.length, radius, self.half_span, capsules)
            rotation = tip.rotation_difference(base.to_quaternion().inverted() @ (point - head))
            b.rotation_quaternion = rotation
            solved[key] = base @ rotation.to_matrix().to_4x4()
            point = solved[key] @ tip
            assert abs((point - head).length - tip.length) < .00001
            if spring['collide']:
                depth = max(radius + r - distance(head, point, a, ab) for a, ab, r in capsules)
                self.penetration[key] = max(self.penetration.get(key, 0), depth)
            self.state[key] = point, last, target

    def vertices(self):
        self.graph.update()
        return self.mesh.evaluated_get(self.graph).data.vertices

    def sample(self):
        vertices = self.vertices()
        return {key: vertices[i].co.copy() for key, i in self.samples.items()}

    def play(self, clip, frames):
        self.start(clip)
        for tick in range(4 * frames + 1):
            self.scene.frame_set(tick // 4, subframe=(tick % 4) / 4)
            if tick:
                self.step()
            if tick % 4 == 0:
                self.graph.update()
                yield tick // 4

    def check(self, clip):
        end = CLIPS[clip]
        peaks = {name: 0 for name in self.samples}
        start = []
        previous = None
        max_step = 0
        for frame in self.play(clip, end + 15):
            tip = self.rig.pose.bones['head'].matrix.inverted() @ self.state['spring_braid_7'][0]
            if previous is not None:
                max_step = max(max_step, (tip - previous).length)
            previous = tip
            for b in self.links:
                actual = b.matrix @ Vector(b['spring']['tip'])
                assert (actual - self.state[b.name][0]).length < .00001, b.name
            on = self.sample()
            rotations = [b.rotation_quaternion.copy() for b in self.links]
            self.reset()
            off = self.sample()
            if frame == 0:
                start = [v.co.copy() for v in self.vertices()]
            if frame == end and clip != 'turn':
                assert max((a - b.co).length for a, b in zip(start, self.vertices())) < .00001
            for b, q in zip(self.links, rotations):
                b.rotation_quaternion = q
            for name in self.samples:
                delta = 1000 * (on[name] - off[name])
                peaks[name] = max(peaks[name], delta.length)
                yield clip, frame, name, delta.x, delta.z, -delta.y, delta.length
        assert max(self.penetration.values()) < .00001, (clip, self.penetration)
        assert max_step < .1, (clip, max_step)
        assert min(peaks.values()) > .5 and max(peaks.values()) < 25, (clip, peaks)
        print(clip, 'peak mm', {key: round(v, 2) for key, v in peaks.items()},
              'max link penetration mm', round(max(self.penetration.values()) * 1000, 5),
              'max braid step mm', round(max_step * 1000, 2))


def main():
    if not bpy.app.background:
        raise RuntimeError('Use a new background process')
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.context.scene.render.fps = 30
    bpy.ops.import_scene.gltf(filepath=str(Path(__file__).with_name('runner.glb')), bone_heuristic='BLENDER')
    trial = Trial()
    rows = [row for clip in CLIPS for row in trial.check(clip)]
    if '--' in sys.argv:
        path = Path(sys.argv[sys.argv.index('--') + 1])
        with path.open('x', newline='') as f:
            out = csv.writer(f)
            out.writerow(('clip', 'frame', 'joint', 'x_mm', 'y_mm', 'z_mm', 'distance_mm'))
            out.writerows(rows)


if __name__ == '__main__':
    main()
