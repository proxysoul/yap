# Credits

Everything in this repository is original work under the MIT license, except the third-party material listed here. The scans and textures below are not stored in the repository; the scripts download them into `.play/` and check their checksums. Frames and videos in `proof/` that show them are renders, credited here.

## Kite and the Sun Court

`runner.glb` (Kite), `arena.glb` (the Sun Court) and `courier.scn` (both converted for SceneKit) are made from code by `make.py` and are released under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). `canopy.wav` is written by `canopy.py`.

Hood Raider can also wear a character you supply yourself: `suit.py` converts your own GLB into `.play/suit.scn` and `.play/take.bin`, which stay out of the repository.

## Scans (CC BY 4.0)

Used by the DirectX 12 and Vulkan scenes in `gpu/` and by the local forest build. Converted and decimated in Blender by `scan.py`, placed with adjusted scale and materials:

- [Rock Photogrammetry](https://sketchfab.com/3d-models/rock-photogrammetry-f392fc9beed94c54badada1192cd36e2) by k.kokkinos
- [Tree stump in a german forest](https://sketchfab.com/3d-models/tree-stump-in-a-german-forest-d3fdff34f8cb4152854d170532a33c64) by toxiccrack
- [Moss covered rock pile](https://sketchfab.com/3d-models/moss-covered-rock-pile-b7461a9388fc4a6f96726d54df7e641d) and [Rock Terrain 4](https://sketchfab.com/3d-models/rock-terrain-4-3a0e4dec66154901bf905384622183dd) by Lassi Kaukonen (@thesidekick). For direct rendering only; keep the NoAI notices.

License: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## Textures and sky (CC0)

[Poly Haven](https://polyhaven.com/license): Rock Moss Set 01, Pine Bark, Snow 02, Forest Leaves 02, Rock Face 04, Rocky Terrain 02, Mossy Stone Wall, Forest Ground 04, Weathered Brown Planks, Rusty Metal 04, Rock Face 03 and Kloppenheim 06 Pure Sky. URLs and checksums are in `landscape.py`.

## Motion

Walking and running use clips 07_01 and 09_01 from the [CMU Graphics Lab Motion Capture Database](https://mocap.cs.cmu.edu/) via the [BVH mirror](https://github.com/una-dinosauria/cmu-mocap). The data was obtained from mocap.cs.cmu.edu. The database was created with funding from NSF EIA-0196217. `gait.py` turns the clips into the looping joint rotations in `gait.bin` and `movements.bin`.

## Rebuilding the art

Place the four scan GLBs next to `scan.py` and run Blender in background mode with that script and auto-execution disabled, then copy the four mesh and PNG pairs into `.play/`. The game itself uses no Python or Swift runtime; Python and Blender are only used to prepare art.
