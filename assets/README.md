# Sun Court and Kite

Hood Raider revision: runner.glb was remodeled from a supplied screenshot and reimported in Blender (63,461 vertices). The preview, hash, validator, CC0 declaration and motion measurements below refer to the earlier model only. The game uses a simplified spring response, not the offline solver.

![Sun Court with Kite running, turning and jumping](preview.webp)

Kite is an original adult courier. Both models are [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). They need no textures, external files or extensions. The images here are Blender Cycles renders of the reimported models, not gameplay.

[Watch the jump and turn with springs off and on](motion.webp) · [Blender reference solver](motion.py)

## Rebuild and verify

`make.py` is the sole source of both GLBs. From the repository root, using Blender 5.3.1:

```sh
blender -b --factory-startup --disable-autoexec --python-exit-code 1 --python assets/make.py
blender -b --factory-startup --disable-autoexec --python-exit-code 1 --python assets/motion.py -- kite.csv
```

The second command is an independent reimport and A/B test. Omit `-- kite.csv` to check without writing, or choose a new CSV name. No add-on is required. For visual verification only, a temporary MCP for Blender 2.6.6 session inspected the reimported weights and capsules, posed each clip and rendered the previews. Two fresh headless exports on separate machines matched each other and the shipped GLBs with `cmp`. Khronos glTF Validator 2.0.0-dev.3.10 reported zero errors and zero warnings for both. `runner.glb` SHA-256: `827835e78265873316866480ac3b066fcf6e6f98a36c7e25f16dfc301af12322`.

## Model contract

- `arena.glb`: 311,084 bytes, 5,652 triangles, 10 material primitives. The floor is at Y = 0 inside a 16 m square. `Sun Court` → `extras.crateXYZ` holds eight bottom-center XYZ triples, flattened. Approximate each crate by a 1.5 × 1 × 1.5 m box. Two stacks are 2 m high.
- `runner.glb`: 392,736 bytes, 6,433 vertices, 7,690 triangles, 12 material primitives. Kite stands 1.766 m tall and faces +Z, with +Y up. One skin, 32 joints. The 13 animated joints are `hips`, `chest`, `head` and paired `arm`, `elbow`, `thigh`, `shin`, `foot` with `.L` and `.R` suffixes. The old scarf joint is gone.
- Four clips at 30 samples/s. `idle` (2.4 s) and `run` (0.8 s) loop in place. Advance the instance at 3 m/s while running. `jump` (1.4 s) includes crouch, takeoff on frame 9, a 0.7 s ballistic arc, contact on frame 30 and recovery by frame 42. `turn` (0.7 s) leads with the head, then pivots the hips 90° from frame 3 to 12, finishing at +X. It is not a loop. The clips contain root motion: do not add the jump arc or pivot a second time in a character controller.

## Spring data

The 19 `spring_` joints form nine chains. No animation channels target them. Every link carries `node.extras.spring` with `tip` (joint-local XYZ in meters), `stiffness` (s⁻²), `damping` (s⁻¹), `gravity` (positive downward m/s²), `radius` (m), `limit` (radians, shown below in degrees), `collide` (boolean). Follow node children in order from each root. The tip is provided even for a terminal link with no child.

| Joint names | Root parent | Stiffness | Damping | Gravity | Radius | Limit | Collide |
|---|---|---:|---:|---:|---:|---:|---|
| `spring_braid_1` … `spring_braid_7` | head | 300 | 18 | 8.5 | .034 | 36° | yes |
| `spring_strap_1.L`, `spring_strap_2.L` and `.R` pair | corresponding thigh | 360 | 17 | 9.81 | .014 | 32° | yes |
| `spring_pouch` | hips | 470 | 21 | 9.81 | .039 | 20° | yes |
| `spring_flap_1` … `spring_flap_3` | hips | 210 | 14 | 7.2 | .049 | 42° | yes |
| `spring_chest.L`, `spring_chest.R` | chest | 710 | 19 | 1 | .061 | 12° | no |
| `spring_glute.L`, `spring_glute.R` | hips | 920 | 23 | 1.3 | .074 | 10° | no |

Each chest helper influences 164 exported vertices with 63 distinct positive weights, peaking at 0.820. Each glute helper influences 51 with 51 distinct weights, peaking at 0.790. Weights taper into the parent and across the centerline. These four helpers sit inside the body, so they do not collide against the shell they deform.

Five `node.extras.capsule` records use joint-local `a`, `b`, `radius`, all in meters. Transform both endpoints by the animated joint matrix, not its inverse-bind-corrected skinning matrix.

| Node | a | b | Radius |
|---|---|---|---:|
| `head` | (0, .115, 0) | (0, .190, 0) | .111 |
| `chest` | (0, .060, 0) | (0, .275, .014) | .159 |
| `hips` | (−.051, .012, −.012) | (.051, .012, −.012) | .135 |
| `thigh.L`, `thigh.R` | (0, .035, 0) | (0, .335, 0) | .105 |

## Motion reference

`motion.py` advances the reimported rig at 120 Hz, warming up for 0.5 s at frame zero and holding each final pose for 0.5 s. Compute each target from the animation **without** spring rotations. Use the already solved parent only for the link origin and swing axis. Feeding solved rotations into the next target amplifies small motions down the braid.

For each link, spring toward the target and decay relative velocity by `exp(−damping × dt)`. Apply gravity, clamp the swing, then project against capsules while preserving length. Contact takes priority over the swing limit. The test checks the whole segment including its radius against every body capsule, not just its tip. Maximum measured penetration was 0 mm for all four trajectories, within a 0.01 mm test tolerance. These are discrete proxy checks, not a guarantee of triangle-level or continuous collision.

Each frame compares a mesh vertex with maximum weight for each helper, with and without solver rotations on the same pose. The CSV contains signed XYZ differences in glTF axes plus distance in millimeters, 892 rows. Peaks below include the hold. The animation shows jump and turn at one-third speed, with six hold frames and the larger left/right distance per region. This is a baseline for comparing the same rig and clips, not a measurement of another game's animation.

| Clip | Chest L / R (mm) | Glute L / R (mm) | Max braid tip step relative to head (mm per 1/30 s) |
|---|---:|---:|---:|
| idle | 1.23 / 1.23 | 1.02 / 1.02 | 1.36 |
| run | 15.35 / 15.16 | 11.81 / 11.81 | 14.52 |
| jump | 21.38 / 21.38 | 16.65 / 16.65 | 53.93 |
| turn | 12.91 / 8.95 | 10.69 / 16.48 | 36.08 |

## Loading these files in Yap (proposal)

1. Reuse a 512 KiB `slurp` tape. Verify the [GLB 2.0](https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html#glb-file-format-specification) magic, version, file length and aligned JSON and BIN chunk lengths. Decode the JSON once. Cap each file at 128 accessors and views, 40 nodes, 32 joints, 16 primitives and four clips. Reject unsupported formats and out-of-range references before upload.
2. Each primitive uses separate packed float32 `POSITION` and `NORMAL` triples, uint16 indices and linear base color, roughness and metallic factors. No UVs. Resolve `BIN start + view offset + accessor offset`; bound the final element using count, stride and element size without wrapping. Reject out-of-range indices.
3. Kite adds uint8 `JOINTS_0` and float32 `WEIGHTS_0` quadruples. Blend all nonzero influences; 1,258 vertices use more than one. Joint indices address `skin.joints`, not `nodes` directly. Follow animation channels to samplers (seconds, translations and XYZW rotations). Respect STEP and LINEAR, use shortest-path quaternion slerp for LINEAR rotations, and keep defaults for unauthored channels.
4. Traverse parents before children, solve springs, then skin. For Kite's identity mesh transform the palette is `jointWorld * inverseBind`, in skin order. Keep the instance transform separate. Each palette needs 32 × 64 = 2,048 bytes. Reuse fixed GPU buffers only after their frame fence completes. The reference keeps three float32 XYZ positions per spring, 684 bytes per actor tightly packed, plus derived matrices and five moving capsules. Reset the position history on spawn or teleport.
