from math import acos, atan2, cos, hypot, pi, radians, sin, tau
from pathlib import Path

import bpy
from mathutils import Euler, Matrix, Vector


OUT = Path(__file__).resolve().parent
BANNER = 'CC0-1.0 | https://creativecommons.org/publicdomain/zero/1.0/'


def material(name, rgb, rough=.78, metal=0):
    m = bpy.data.materials.new(name)
    rgb = [(v / 255) ** 2.2 for v in bytes.fromhex(rgb)] + [1]
    shader = m.node_tree.nodes['Principled BSDF'].inputs
    shader['Base Color'].default_value = rgb
    shader['Roughness'].default_value = rough
    shader['Metallic'].default_value = metal
    m.use_backface_culling = True
    return m


class Shape:
    def __init__(self):
        self.points, self.faces, self.surfaces, self.groups = [], [], [], {}
        self.frame = Matrix.Identity(4)
        self.bone = None
        self.smooth = []

    def loft(self, mat, rings, sides=8):
        base = len(self.points)
        for z, w, d, x, y in rings:
            for i in range(sides):
                angle = (i + .5) * tau / sides
                scale = .5 / cos(pi / sides)
                self.points.append(self.frame @ Vector((x + w * scale * cos(angle), y + d * scale * sin(angle), z)))
        last = len(self.points) - sides
        self.faces.append(tuple(reversed(range(base, base + sides))))
        for low in range(base, last, sides):
            for i in range(sides):
                a, b = low + i, low + (i + 1) % sides
                self.faces.append((a, b, b + sides, a + sides))
        self.faces.append(tuple(range(last, last + sides)))
        if self.bone and sides >= 8:
            self.smooth.extend(range(len(self.surfaces) + 1, len(self.faces) - 1))
        self.surface(mat, base)

    def surface(self, mat, base):
        self.surfaces.extend([mat] * (len(self.faces) - len(self.surfaces)))
        if self.bone:
            for i in range(base, len(self.points)):
                weights = self.bone(*self.points[i]) if callable(self.bone) else {self.bone: 1}
                assert len(weights) <= 4 and abs(sum(weights.values()) - 1) < 1e-6
                for name, weight in weights.items():
                    if weight > 0:
                        self.groups.setdefault(name, {}).setdefault(weight, []).append(i)

    def block(self, mat, x, y, z, w, d, h, tilt=0):
        old = self.frame
        self.frame = old @ Matrix.Translation((x, y, z)) @ Matrix.Rotation(radians(tilt), 4, 'Y')
        self.loft(mat, [(-h / 2, w, d, 0, 0), (h / 2, w, d, 0, 0)], 4)
        self.frame = old

    def finish(self, name):
        data = bpy.data.meshes.new(name)
        data.from_pydata(self.points, [], self.faces)
        slots = list(dict.fromkeys(self.surfaces))
        for m in slots:
            data.materials.append(m)
        for face, mat in zip(data.polygons, self.surfaces):
            face.material_index = slots.index(mat)
        for i in self.smooth:
            data.polygons[i].use_smooth = True
        data.update()
        obj = bpy.data.objects.new(name, data)
        bpy.context.collection.objects.link(obj)
        for bone, weights in self.groups.items():
            group = obj.vertex_groups.new(name=bone)
            for weight, points in weights.items():
                group.add(points, weight, 'REPLACE')
        return obj


def arena():
    stone = material('Travertine', 'E8C495')
    sun = material('Limestone', 'FFE5AF')
    clay = material('Red earth', 'BE7951')
    tile = material('Paving', 'D5AC85')
    shade = material('Recess', '313041')
    deep = material('Lapis', '155066')
    jade = material('Glaze', '168686', .35)
    brass = material('Sun metal', 'FFC357', .41, .40)
    red = material('Vermilion', 'DE502D')
    wood = material('Cedar', 'A45131')
    s = Shape()
    box = s.block
    box(shade, 0, 0, -.085, 16.4, 16.4, .14)
    for i in range(8):
        for j in range(8):
            box(tile if (i + j) % 3 else stone, i * 2 - 7, j * 2 - 7, -.05, 1.982, 1.982, .1)
    for i, (radius, mat) in enumerate([(3.55, deep), (3.4, brass), (3.3, deep), (3, jade), (2.86, tile)]):
        s.loft(mat, [(-.01, radius, radius, 0, 0), (.002 * (i + 1), radius, radius, 0, 0)], 12)
    for i in range(8):
        s.frame = Matrix.Rotation(i * pi / 4, 4, 'Z')
        s.loft(deep if i % 2 else brass, [(.011, .56, .48, 0, .48), (.012, .012, .01, 0, 1.32 if i % 2 == 0 else .97)], 4)
    s.loft(brass, [(.009, 1, 1, 0, 0), (.016, 1, 1, 0, 0)], 12)
    for wall in range(4):
        s.frame = Matrix.Rotation(wall * pi / 2, 4, 'Z')
        accent = (jade, red, deep, clay)[wall]
        box(stone, 0, 8.19, 1.53, 16.4, .38, 3.08)
        box(clay, 0, 7.968, .48, 16, .08, .96)
        box(deep, 0, 7.92, .21, 16, .19, .42)
        box(brass, 0, 7.916, .49, 16, .08, .07)
        box(sun, 0, 7.938, 1.03, 16, .166, .16)
        box(accent, 0, 7.96, 2.77, 16, .11, .26)
        box(sun, 0, 8.15, 3.14, 16.3, .64, .18)
        for x in (-7.82, -4.54, 4.54):
            box(tile, x, 7.94, 1.74, .55, .63, 3.48)
            box(deep, x, 7.9, .45, .73, .8, .9)
            box(brass, x, 7.9, .93, .77, .83, .08)
            box(sun, x, 7.94, 3.52, .81, .83, .21)
            box(accent, x, 7.61, 2.83, .33, .05, .96)
            box(brass, x, 7.56, 2.54, .23, .052, .23, 45)
        box(shade, 0, 7.88, 1.76, 3.76, .35, 3.52)
        for side in (-1, 1):
            box(deep, side * .76, 7.71, 1.49, 1.46, .14, 2.98)
            box(accent, side * .95, 7.63, 1.44, .75, .08, 2.77)
            box(brass, side * 1.32, 7.564, 1.48, .05, .06, 2.96)
            box(sun, side * 1.82, 7.73, 1.81, .54, .53, 3.62)
            box(clay, side * 1.82, 7.7, .54, .76, .64, 1.08)
            box(brass, side * 1.82, 7.7, 1.14, .72, .62, .13)
            box(deep, side * 1.82, 7.69, 3.32, .77, .68, .47)
            box(accent, side * 3.17, 7.95, 2.38, 1.07, .13, 1.63)
            box(accent, side * 3.17, 7.94, 1.59, .75, .106, .75, 45)
            box(brass, side * 3.17, 7.86, 2.25, .48, .06, .48, 45)
            box(accent, side * 3.17, 7.817, 2.25, .29, .045, .29, 45)
        box(sun, 0, 7.92, 3.66, 4.9, .99, .27)
        box(accent, 0, 7.92, 3.91, 4.47, .83, .24)
        box(brass, 0, 7.9, 4.055, 4.61, .89, .08)
        box(brass, 0, 7.47, 2.08, .89, .19, .89, 45)
        box(shade, 0, 7.34, 2.08, .66, .14, .66, 45)
        box(accent, 0, 7.24, 2.08, .43, .14, .43, 45)
    crates = [(-4, 3, 0), (-2.45, 3, 0), (-4, 3, 1), (3.25, 4, 0),
              (4, -.75, 0), (4, -2.35, 0), (4, -2.35, 1), (-3.3, -3, 0)]
    for i, (x, y, z) in enumerate(crates):
        s.frame = Matrix.Translation((x, y, z))
        box(wood, 0, 0, .5, 1.36, 1.36, .86)
        for h in (.06, .94):
            box(shade, 0, 0, h, 1.46, 1.46, .12)
        for side in (-1, 1):
            for other in (-1, 1):
                box(clay, side * .616, other * .616, .5, .2, .2, .76)
        for side in range(4):
            s.frame = Matrix.Translation((x, y, z)) @ Matrix.Rotation(side * pi / 2, 4, 'Z')
            box(clay, 0, -.693, .5, 1.08, .06, .117, -32)
            box(red if i % 2 else jade, 0, -.73, .5, .32, .036, .32, 45)
            box(sun, 0, -.756, .5, .145, .032, .145, 45)
        s.frame = Matrix.Translation((x, y, z))
        box(clay, 0, 0, .998, 1.24, 1.24, .01)
    court = s.finish('Sun Court')
    court['crateXYZ'] = [float(v) for x, y, z in crates for v in (x, z, -y)]


SIDES = ((-1, '.R'), (1, '.L'))
BRAID = [(0, y, z) for y, z in [(.149, 1.68), (.203, 1.632), (.22, 1.555), (.222, 1.474),
                                  (.219, 1.393), (.213, 1.312), (.21, 1.234), (.204, 1.16)]]
FLAP = [(-.063, .183, 1.019), (-.063, .205, .924), (-.063, .217, .816), (-.063, .23, .708)]


def skeleton():
    data = bpy.data.armatures.new('Courier')
    rig = bpy.data.objects.new('Courier', data)
    bpy.context.collection.objects.link(rig)
    bpy.context.view_layer.objects.active = rig
    bpy.ops.object.mode_set(mode='EDIT')
    springs = {}
    capsules = {}

    def bone(name, parent, start, end):
        b = data.edit_bones.new(name)
        b.head, b.tail = start, end
        if parent:
            b.parent = data.edit_bones[parent]

    def chain(parent, name, path, stiffness, damping, gravity, radius, limit, side='', collide=True):
        for i, (start, end) in enumerate(zip(path, path[1:]), 1):
            link = 'spring_' + name + (f'_{i}' if len(path) > 2 else '') + side
            bone(link, parent, start, end)
            length = (Vector(end) - Vector(start)).length
            springs[link] = dict(tip=[0., length, 0.], stiffness=stiffness, damping=damping,
                                 gravity=gravity, radius=radius, limit=radians(limit), collide=collide)
            parent = link

    def capsule(name, a, b, radius):
        capsules[name] = dict(a=[float(v) for v in a], b=[float(v) for v in b], radius=radius)

    bone('hips', None, (0, 0, .91), (0, 0, 1.08))
    bone('chest', 'hips', (0, 0, 1.08), (0, 0, 1.49))
    bone('head', 'chest', (0, 0, 1.49), (0, 0, 1.74))
    capsule('head', (0, .115, 0), (0, .19, 0), .111)
    capsule('chest', (0, .06, 0), (0, .275, .014), .159)
    capsule('hips', (-.051, .012, -.012), (.051, .012, -.012), .135)
    chain('head', 'braid', BRAID, 300, 18, 8.5, .034, 36)
    chain('hips', 'flap', FLAP, 210, 14, 7.2, .049, 42)
    chain('hips', 'pouch', [(.176, .089, 1.038), (.199, .09, .921)], 470, 21, 9.81, .039, 20)
    for sign, side in SIDES:
        x = sign * .094
        bone('thigh' + side, 'hips', (x, 0, .91), (x, 0, .505))
        bone('shin' + side, 'thigh' + side, (x, 0, .505), (x, 0, .1))
        bone('foot' + side, 'shin' + side, (x, 0, .1), (x, -.18, .1))
        capsule('thigh' + side, (0, .035, 0), (0, .335, 0), .105)
        strap = [(sign * a, -.032, z) for a, z in [(.217, .77), (.223, .694), (.221, .613)]]
        chain('thigh' + side, 'strap', strap, 360, 17, 9.81, .014, 32, side)
        x = sign * .073
        chain('chest', 'chest', [(x, -.017, 1.317), (x, -.148, 1.317)], 710, 19, 1., .061, 12, side, False)
        chain('hips', 'glute', [(x, .013, .91), (x, .148, .91)], 920, 23, 1.3, .074, 10, side, False)
        x = sign * .197
        bone('arm' + side, 'chest', (x, 0, 1.419), (x, 0, 1.115))
        bone('elbow' + side, 'arm' + side, (x, 0, 1.115), (x, 0, .856))
    bpy.ops.object.mode_set(mode='OBJECT')
    for name, spring in springs.items():
        rig.pose.bones[name]['spring'] = spring
    for name, cap in capsules.items():
        rig.pose.bones[name]['capsule'] = cap
    return rig


def smooth(t):
    t = min(1., max(0., t))
    return t * t * (3 - 2 * t)


def jacket(x, y, z):
    hip = smooth((1.15 - z) / .109)
    taper = 1 - ((abs(x) - .073) / .108) ** 2 - ((z - 1.317) / .115) ** 2
    w = .82 * smooth(taper) * smooth((-y - .039) / .09)
    mix = smooth(.5 + x / .094)
    return {'chest': 1 - w - hip, 'hips': hip, 'spring_chest.L': w * mix, 'spring_chest.R': w * (1 - mix)}


def trousers(x, y, z):
    side = '.L' if x > 0 else '.R'
    taper = 1 - ((abs(x) - .073) / .116) ** 2 - ((z - .91) / .119) ** 2
    w = .79 * smooth(taper) * smooth((y - .024) / .1)
    leg = smooth((.926 - z) / .124) * (1 - w) * (1 - smooth((z - .799) / .04) * (1 - smooth(abs(x) / .05)))
    mix = smooth(.5 + x / .092)
    return {'hips': 1 - leg - w, 'thigh' + side: leg, 'spring_glute.L': w * mix, 'spring_glute.R': w * (1 - mix)}


def leggings(s, mat):
    start = len(s.points)
    s.bone = trousers

    def point(x, y, z):
        s.points.append(Vector((x, y, z)))
        return len(s.points) - 1

    def stitch(low, high):
        for i in range(len(high)):
            s.faces.append((low[i - 1], low[i], high[i], high[i - 1]))

    seam = [point(0, .009 + .12 * cos(i * pi / 6), .857 - .052 * sin(i * pi / 6)) for i in range(7)]
    belt = []
    for sign in (1, -1):
        prev = None
        for z, w, d, y in [(.469, .106, .116, 0), (.54, .121, .134, -.002), (.641, .145, .164, .002),
                            (.742, .164, .195, .002), (.808, .181, .221, .005)]:
            ring = []
            for i in range(20):
                angle = (i - 7) * pi / 10
                ring.append(point(sign * (.094 + .5 * w * cos(angle)), y + .5 * d * sin(angle), z))
            if sign < 0:
                ring.reverse()
            if prev is None:
                s.faces.append(tuple(reversed(ring)))
            else:
                stitch(prev, ring)
            prev = ring
        arc = [point(sign * .178 * sin(i * pi / 14), .009 - .12 * cos(i * pi / 14), .857) for i in range(1, 14)]
        ring = [seam[-1]] + arc + seam[:-1]
        if sign < 0:
            ring.reverse()
        stitch(prev, ring)
        belt.extend([seam[-1]] + arc if sign > 0 else [seam[0]] + arc[::-1])
    for z, w, d, y in [(.888, .365, .25, .017), (.918, .366, .261, .018), (.95, .361, .25, .014),
                        (.979, .345, .235, .007), (1.016, .32, .217, 0), (1.064, .289, .201, 0)]:
        ring = [point(.5 * w * sin(i * pi / 14), y - .5 * d * cos(i * pi / 14), z) for i in range(28)]
        stitch(belt, ring)
        belt = ring
    s.smooth.extend(range(len(s.surfaces), len(s.faces)))
    s.faces.append(tuple(belt))
    s.surface(mat, start)


def ribbon(name, z_values, side=''):
    names = [f'spring_{name}_{i}{side}' for i in range(1, len(z_values))]

    def weights(x, y, z):
        centers = [(a + b) / 2 for a, b in zip(z_values, z_values[1:])]
        for i, (a, b) in enumerate(zip(centers, centers[1:])):
            if z >= b:
                w = smooth((z - b) / (a - b))
                return {names[i]: w, names[i + 1]: 1 - w}
        return {names[-1]: 1}

    return weights


def runner(rig):
    ink = material('Obsidian', '141323', .54)
    suit = material('Indigo', '32375A', .66)
    armor = material('Lagoon', '137187', .46, .13)
    light = material('Turquoise', '61F6E1', .23)
    ivory = material('Linen', 'FFF0CC', .58)
    fire = material('Tangerine', 'FF6B25', .55)
    gold = material('Marigold', 'FFB127', .38, .32)
    cloth = material('Poppy', 'C42A2F')
    skin = material('Amber', 'BB704E', .65)
    lip = material('Umber', '773731', .5)
    hair = material('Midnight', '211B34', .34)
    strand = material('Mulberry', '483153', .38)
    s = Shape()
    box, loft = s.block, s.loft
    leggings(s, suit)
    s.bone = jacket
    loft(armor, [(.997, .312, .209, 0, 0), (1.06, .285, .199, 0, 0), (1.125, .258, .183, 0, 0),
                 (1.202, .298, .213, 0, -.002), (1.246, .316, .237, 0, -.009), (1.282, .332, .26, 0, -.014),
                 (1.318, .346, .272, 0, -.015), (1.352, .341, .256, 0, -.011), (1.393, .338, .22, 0, 0),
                 (1.429, .36, .196, 0, 0), (1.465, .246, .165, 0, 0), (1.49, .141, .116, 0, 0)], 24)
    for sign, side in SIDES:
        rings = []
        for k in range(25):
            a = -.49*pi + .98*pi*k/24
            rings.append((1.308+.098*sin(a),.188*cos(a),.218*cos(a),sign*.084,-.104+.019*sin(a)))
        loft(armor, rings, 36)
        for n in range(3):
            loft([gold,light,gold][n], [(z,.005,.006,sign*(x+.009*n),y) for z,x,y in [(1.008,.02,-.114),(1.072,.081,-.087),(1.123,.059,-.085),(1.21,.049,-.109),(1.31,.017,-.163),(1.398,.045,-.104),(1.461,.049,-.085)]],8)
    loft(ink,[(1.417,.356,.208,0,0),(1.46,.275,.17,0,0),(1.505,.132,.125,0,0)],32)
    s.bone = 'chest'
    loft(skin, [(1.449, .146, .124, 0, 0), (1.503, .102, .105, 0, 0), (1.579, .112, .117, 0, -.006)], 12)
    loft(fire, [(1.487,.148,.144,0,0),(1.51,.138,.136,0,0)],32)
    loft(gold, [(1.51,.14,.138,0,0),(1.514,.14,.138,0,0)],32)
    s.bone = 'spring_pouch'
    loft(ink, [(.905, .073, .082, .198, .09), (.925, .104, .131, .19, .091), (1.022, .094, .118, .177, .079)], 8)
    loft(fire, [(.968, .095, .129, .193, .092), (1.021, .105, .13, .179, .08)], 8)
    box(ink, .237, .09, .98, .021, .032, .077, -7)
    box(gold, .251, .09, .981, .01, .027, .029)
    s.bone = ribbon('flap', [z for x, y, z in FLAP])
    loft(cloth, [(.697, .04, .011, -.09, .23), (.758, .117, .011, -.066, .223), (.816, .121, .012, -.063, .217),
                 (.87, .126, .012, -.063, .211), (.924, .132, .012, -.063, .205), (.983, .134, .013, -.063, .171),
                 (1.033, .136, .014, -.063, .114)], 4)
    loft(fire, [(.749, .11, .014, -.067, .224), (.779, .12, .014, -.065, .221)], 4)
    box(gold, -.063, .226, .831, .048, .009, .048, 45)
    box(cloth, -.063, .232, .831, .026, .006, .026, 45)
    s.bone = 'head'
    loft(skin, [(1.526, .055, .066, 0, -.06), (1.543, .1, .128, 0, -.035), (1.578, .145, .165, 0, -.019),
                (1.613, .168, .18, 0, -.01), (1.645, .169, .182, 0, -.008), (1.689, .164, .181, 0, -.006),
                (1.728, .111, .14, 0, -.003)], 16)
    loft(skin, [(1.583, .022, .022, 0, -.098), (1.591, .026, .032, 0, -.1), (1.626, .012, .016, 0, -.098)], 8)
    box(lip, 0, -.102, 1.565, .044, .005, .005)
    box(lip, 0, -.103, 1.562, .029, .005, .005)
    loft(hair, [(1.552, .135, .076, 0, .044), (1.619, .19, .147, 0, .035), (1.675, .19, .203, 0, -.002),
                (1.723, .17, .19, 0, 0), (1.755, .114, .14, 0, 0), (1.766, .042, .068, 0, .002)], 16)
    loft(strand, [(1.623, .017, .019, -.069, -.075), (1.672, .074, .041, -.045, -.082),
                  (1.719, .114, .034, .008, -.088), (1.749, .081, .044, .016, -.048)], 8)
    loft(hair, [(1.61, .006, .009, .066, -.071), (1.664, .034, .042, .07, -.069), (1.717, .052, .067, .061, -.055)], 8)
    for sign, side in SIDES:
        x = sign * .036
        s.frame = Matrix.Translation((x, -.091, 1.621)) @ Matrix.Rotation(radians(sign * 23), 4, 'Z')
        loft(ivory, [(-.008, .015, .009, 0, -.002), (0, .041, .014, 0, -.003), (.008, .029, .01, 0, -.002)], 8)
        loft(ink, [(-.008, .01, .006, 0, -.008), (.001, .018, .008, 0, -.008), (.009, .015, .007, 0, -.008)], 8)
        box(armor, 0, -.012, -.003, .012, .002, .005)
        box(ivory, -.003, -.013, .003, .004, .002, .004)
        box(ink, 0, -.009, .008, .043, .004, .004, -sign * 4)
        box(hair, 0, -.006, .023, .044, .007, .007, -sign * 9)
        if sign < 0:
            box(gold, -.009, -.007, -.019, .026, .005, .005, 26)
            box(gold, -.015, -.006, -.028, .015, .004, .004, 26)
        s.frame = Matrix.Identity(4)
        loft(skin, [(1.571, .021, .024, sign * .08, 0), (1.605, .034, .047, sign * .082, .001),
                    (1.625, .025, .04, sign * .083, 0)], 8)
        box(gold, sign * .094, -.003, 1.58, .013, .023, .021)
        box(light, sign * .102, -.003, 1.58, .006, .012, .012)
    loft(hair, [(1.628, .07, .059, 0, .107), (1.68, .117, .137, 0, .092), (1.724, .076, .087, 0, .082)], 12)
    loft(gold, [(1.632, .082, .055, 0, .135), (1.694, .087, .054, 0, .132)], 8)
    for i in range(39):
        a=(i-19)/19
        loft(hair if i%5 else strand,[(1.639+.011*a*a+.004*sin(i*3),.002,.003,.073*a,-.105+.033*a*a),(1.669,.009,.014,.075*a,-.108+.035*a*a),(1.718,.012,.022,.059*a,-.095+.025*a*a),(1.75,.009,.012,.044*a,-.055)],8)
    for i in range(26):
        a=tau*i/26
        loft(hair if i%4 else strand,[(1.64,.005,.008,.016*cos(a),.14+.025*sin(a)),(1.717,.024,.021,.051*cos(a),.138+.049*sin(a)),(1.777,.015,.013,.047*cos(a),.08+.041*sin(a)),(1.791,.009,.01,.021*cos(a),.06+.013*sin(a))],10)
    s.bone = ribbon('braid', [z for x, y, z in BRAID])
    for i in range(32):
        a=tau*i/32
        loft(hair if i%6 else strand,[(z,.003+.024*k/7,.005+.022*k/7,cos(a+.05*k)*.043,y+sin(a+.05*k)*.038) for k,(x,y,z) in enumerate(reversed(BRAID))],8)
    for sign, side in SIDES:
        rings = []
        for i in range(6 * (len(BRAID) - 1) + 1):
            turn = i / 6
            link = min(int(turn), len(BRAID) - 2)
            point = Vector(BRAID[link]).lerp(Vector(BRAID[link + 1]), turn - link)
            size = .033 - .002 * turn
            angle = turn * pi
            r = size * sign * .43
            rings.append((point.z, 1.13 * size, 1.19 * size, r * cos(angle), point.y + r * sin(angle)))
        loft(hair if sign == 1 else strand, reversed(rings), 8)
    for i in (0, 3, 6):
        a, b = Vector(BRAID[i]), Vector(BRAID[i + 1])
        width = 2.14 * (.033 - .002 * i)
        loft(gold if i != 3 else fire, [(p.z, width, width, 0, p.y) for p in (a.lerp(b, .88), a.lerp(b, .62))], 12)
    for sign, side in SIDES:
        x = sign * .197
        s.bone = 'arm' + side
        loft(skin,[(1.07,.062,.07,x,0),(1.119,.08,.08,x,0),(1.25,.093,.092,x,0),(1.367,.11,.115,x,0),(1.408,.111,.117,x,0),(1.448,.084,.093,x-sign*.013,0),(1.46,.047,.067,x-sign*.029,0)],24)
        s.bone='elbow'+side
        loft(skin,[(.76,.04,.08,x,-.017),(.79,.058,.094,x,-.014),(.86,.053,.062,x,0),(1.025,.082,.09,x,0),(1.10,.08,.08,x,0),(1.14,.074,.074,x,0)],24)
        for i, length in enumerate((.047, .059, .062, .055)):
            y = .018 - .022 * i
            loft(skin, [(.777 - length, .02, .014, x - sign * .011, y - .005),
                       (.791 - length, .03, .022, x - sign * .009, y - .004), (.757, .036, .023, x + sign * .005, y),
                       (.786, .038, .024, x + sign * .009, y)], 8)
        loft(gold,[(.86,.066,.074,x,0),(.867,.068,.075,x,0)],20)
        x=sign*.094
        s.bone='thigh'+side
        for k in range(6):
            z=.615+k*.045
            for d in (-1,1):
                xx=sign*(.169+k*.005)
                loft(gold,[(z-.009,.019,.018,xx,d*.042),(z+.009,.019,.018,xx,d*.042)],12)
                if k<5:
                    loft(fire,[(z+t*.045,.008,.015,xx+sign*(.012*sin(pi*t)+.005*t),d*.042*(1-2*t)) for t in (0,.25,.5,.75,1)],8)
        s.bone = ribbon('strap', [.77, .694, .613], side)
        loft(fire, [(.61, .009, .032, sign * .221, -.032), (.654, .01, .033, sign * .222, -.032),
                    (.694, .012, .033, sign * .223, -.032), (.737, .011, .034, sign * .219, -.032),
                    (.773, .01, .034, sign * .217, -.032)], 4)
        box(gold, sign * .221, -.032, .619, .016, .043, .024)
        s.bone = 'shin' + side
        loft(suit,[(.085,.082,.101,x,0),(.177,.071,.089,x,0),(.339,.117,.148,x,.014),(.404,.114,.13,x,.009),(.49,.106,.114,x,0),(.52,.105,.115,x,0)],28)
        loft(gold,[(z,.005,.005,x-sign*.018,y) for z,y in [(.09,-.049),(.177,-.043),(.339,-.059),(.404,-.054),(.49,-.056),(.65,-.08),(.81,-.106)]],8)
        s.bone='foot'+side
        loft(ink,[(0,.045,.06,x,-.143),(.021,.097,.135,x,-.123),(.062,.103,.182,x,-.071),(.096,.092,.146,x,-.016),(.14,.08,.089,x,0)],24)
        loft(ink,[(0,.026,.032,x,.046),(.091,.059,.074,x,.035)],12)
        for d in (-1,1):
            loft(light,[(.022,.013,.012,x+d*.04,-.139),(.097,.014,.013,x+d*.052,.024),(.173,.009,.01,x+d*.033,.048)],10)
    for mat, color, rough, metallic in [(armor,'323640',.28,.6),(suit,'242730',.36,.41),(fire,'08CFC6',.22,.24),(gold,'E7AD52',.24,.72),(cloth,'181919',.42,.4),(skin,'F0B498',.57,0),(hair,'16151A',.35,.15),(strand,'342C30',.38,.16),(ivory,'D9FAF4',.31,.2)]:
        shader = mat.node_tree.nodes['Principled BSDF'].inputs
        shader['Base Color'].default_value = [(v/255)**2.2 for v in bytes.fromhex(color)]+[1]
        shader['Metallic'].default_value = metallic
        shader['Roughness'].default_value = rough
    assert set(s.groups) == set(rig.data.bones.keys())
    body = s.finish('Kite')
    body.parent = rig
    bpy.context.view_layer.objects.active = body
    body.select_set(True)
    modifier=body.modifiers.new('Silk','SUBSURF')
    modifier.levels=1
    bpy.ops.object.modifier_apply(modifier=modifier.name)
    body.modifiers.new('Skin', 'ARMATURE').object = rig


def leg(hip, y, z, angle):
    knee = 2 * acos(min(1, hypot(y, hip - z) / .81))
    thigh = atan2(y, hip - z) - knee / 2
    return thigh, knee, radians(angle) - thigh - knee


def stride(phase, hip):
    path = [(0, -.30, .1, 0), (.25, .30, .1, 0), (.34, .433, .26, 35),
            (.48, .417, .50, 65), (.625, .015, .429, 33), (.75, -.288, .303, 10),
            (.90, -.422, .20, -10), (1, -.30, .1, 0)]
    for a, b in zip(path, path[1:]):
        if phase <= b[0]:
            t = (phase - a[0]) / (b[0] - a[0])
            return leg(hip, *(u + t * (v - u) for u, v in zip(a[1:], b[1:])))


def animate(rig, name, frames):
    action = bpy.data.actions.new(name)
    action.use_fake_user = True
    rig.animation_data_create().action = action
    bones = rig.pose.bones
    basis = {b.name: b.bone.matrix_local.to_quaternion() for b in bones}
    for frame in range(frames + 1):
        p = frame / frames
        wave, roll = sin(tau * p), cos(tau * p)
        hip, yaw, lean, twist, look = .91, 0, 0, 0, 0
        crouch = air = height = pivot = 0
        offset = Vector((0, 0, 0))
        if name == 'idle':
            lean, twist, look = -1.6 * wave, 2 * roll, 6 * wave
        elif name == 'run':
            hip = .84 - .041 * sin(2 * tau * p)
            lean, twist, look = 10 + 2 * sin(2 * tau * p), 10 * roll, -8 * roll
        elif name == 'jump':
            crouch = smooth(frame / 5) * (1 - (min(4, max(0, frame - 5)) / 4) ** 2)
            crouch += 1.18 * (1 - (1 - min(1, max(0, frame - 30) / 4)) ** 2) * (1 - smooth((frame - 34) / 8))
            t = min(.7, max(0, (frame - 9) / 30))
            air = sin(pi * t / .7) ** 2
            height = 4.905 * t * (.7 - t)
            hip += height - .157 * crouch
            lean = 22 * crouch + 8 * air
            twist, look = 14 * air, -9 * air
        elif name == 'turn':
            pivot = smooth((frame - 3) / 9)
            yaw = 90 * pivot
            twist = 90 * smooth((frame - 1) / 9) - yaw
            look = 90 * smooth(frame / 7) - yaw - twist
            crouch = .5 * sin(pi * smooth(frame / 17))
            hip -= .12 * crouch
            lean = 12 * crouch
            anchor = Vector((.094, 0, 0))
            offset = anchor - Matrix.Rotation(radians(yaw), 3, 'Z') @ anchor
        rotations = {
            'hips': (0, 0, radians(yaw)),
            'chest': (radians(lean), 0, radians(twist)),
            'head': (radians(-.8 * lean), 0, radians(look)),
        }
        for sign, side in SIDES:
            thigh, knee, foot = 0, 0, 0
            swing, elbow, spread = 5, -14, 7
            if name == 'idle':
                swing += sign * 2 * wave
                elbow -= 3 * roll
            elif name == 'run':
                q = (p + (.5 if sign < 0 else 0)) % 1
                thigh, knee, foot = stride(q, hip)
                reach = cos(tau * (q + .05))
                swing, elbow = 9 + 45 * reach, -75 + 12 * reach
            elif name == 'jump':
                thigh, knee, foot = leg(hip, -sign * .25 * air, .1 + height + (.22 + sign * .05) * air, 24 * air)
                swing += 42 * crouch - (45 - sign * 55) * air
                spread += 17 * air + 11 * crouch
                elbow -= 26 * crouch + 40 * air
            elif name == 'turn':
                lift = sin(pi * pivot) if sign < 0 else 0
                thigh, knee, foot = leg(hip, -.08 * lift, .1 + .096 * lift, 16 * lift)
                swing -= sign * 62 * crouch
                elbow -= 80 * crouch
                spread += 13 * crouch
            rotations['thigh' + side] = (thigh, 0, 0)
            rotations['shin' + side] = (knee, 0, 0)
            rotations['foot' + side] = (foot, 0, 0)
            rotations['arm' + side] = (radians(swing), radians(-spread * sign), 0)
            rotations['elbow' + side] = (radians(elbow), 0, 0)
        for key, angles in rotations.items():
            rest = basis[key]
            bone = bones[key]
            bone.rotation_quaternion = rest.inverted() @ Euler(angles).to_quaternion() @ rest
            bone.keyframe_insert(data_path='rotation_quaternion', frame=frame)
        offset.z = hip - .91
        bones['hips'].location = basis['hips'].inverted() @ offset
        bones['hips'].keyframe_insert(data_path='location', frame=frame)


def export(name, animated=False):
    result = bpy.ops.export_scene.gltf(
        filepath=str(OUT / (name + '.glb')), export_format='GLB', export_copyright=BANNER,
        export_yup=True, export_texcoords=False, export_extras=True, export_animations=animated,
        export_animation_mode='ACTIONS', export_anim_single_armature=True, export_frame_range=False,
        export_force_sampling=True, export_optimize_animation_size=True, export_anim_slide_to_zero=True,
        export_armature_object_remove=True, export_optimize_animation_keep_anim_armature=False,
    )
    if result != {'FINISHED'}:
        raise RuntimeError(result)


if not bpy.app.background:
    raise RuntimeError('Generate in a new background process: blender -b --python assets/make.py')

bpy.ops.wm.read_factory_settings(use_empty=True)
arena()
export('arena')
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.context.scene.render.fps = 30
bpy.context.scene.frame_start = 0
bpy.context.scene.frame_end = 72
rig = skeleton()
runner(rig)
animate(rig, 'idle', 72)
animate(rig, 'run', 24)
animate(rig, 'jump', 42)
animate(rig, 'turn', 21)
export('runner', True)
