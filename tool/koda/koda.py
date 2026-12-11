# Koda, KodLearn's tutor: a small, round fox in KodLearn's orange, built
# from primitives so it can be changed here and rendered again.
#
#   blender --background --python tool/koda/koda.py -- <expression> <out.png> [size] [full|face]
#
# expression: neutral | happy | thinking | hmm, optionally with -blink (eyes
#             closed) or -talk (mouth open): the frames the app animates
# framing: full (the whole Koda) or face (a close-up that reads as a small avatar)
import math
import sys

import bpy
from mathutils import Vector

argv = sys.argv[sys.argv.index('--') + 1:] if '--' in sys.argv else []
EXPRESSION = argv[0] if argv else 'neutral'
OUT = argv[1] if len(argv) > 1 else '/tmp/koda.png'
SIZE = int(argv[2]) if len(argv) > 2 else 1024
FRAMING = argv[3] if len(argv) > 3 else 'full'

def srgb(hex_color):
    """A #RRGGBB colour as Blender's linear RGBA."""
    def lin(c):
        c /= 255
        return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4
    h = hex_color.lstrip('#')
    return (lin(int(h[0:2], 16)), lin(int(h[2:4], 16)), lin(int(h[4:6], 16)), 1)


# ── Colours: KodLearn's orange (lib/theme/kod_palette.dart), fox white, black ──
ORANGE = srgb('#D65C00')
CREAM = srgb('#F7EFE4')
DARK = srgb('#1A1210')
EAR_TIP = srgb('#2A1E19')
BLUSH = (1.0, 0.42, 0.42, 1)
MOUTH_IN = (0.55, 0.12, 0.10, 1)
TONGUE = (1.0, 0.45, 0.45, 1)

# Body: one soft ellipsoid, head and body together.
BODY_C = Vector((0, 0, 1.0))
BODY_R = Vector((1.0, 0.92, 0.97))


def clear():
    bpy.ops.object.select_all(action='SELECT')
    bpy.ops.object.delete()
    for block in (bpy.data.meshes, bpy.data.materials, bpy.data.curves, bpy.data.lights, bpy.data.cameras):
        for b in list(block):
            block.remove(b)


def material(name, color, rough=0.55, emission=0.0, sheen=0.0, coat=0.0):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    p = m.node_tree.nodes['Principled BSDF']
    p.inputs['Base Color'].default_value = color
    p.inputs['Roughness'].default_value = rough
    if 'Sheen Weight' in p.inputs:
        p.inputs['Sheen Weight'].default_value = sheen
    if 'Coat Weight' in p.inputs:
        p.inputs['Coat Weight'].default_value = coat
    if emission:
        p.inputs['Emission Color'].default_value = color
        p.inputs['Emission Strength'].default_value = emission
    return m


def smooth(obj, levels=2):
    for poly in obj.data.polygons:
        poly.use_smooth = True
    mod = obj.modifiers.new('sub', 'SUBSURF')
    mod.levels = levels
    mod.render_levels = levels
    return obj


def ball(name, loc, scale, mat, rot=(0, 0, 0), seg=48):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=seg, ring_count=seg // 2, location=loc, rotation=rot)
    o = bpy.context.object
    o.name = name
    o.scale = scale
    o.data.materials.append(mat)
    for poly in o.data.polygons:
        poly.use_smooth = True
    return o


def on_surface(x, z, out=0.0):
    """The front (negative y) point of the body at x, z, pushed out a little."""
    dx = x / BODY_R.x
    dz = (z - BODY_C.z) / BODY_R.z
    inside = max(0.0, 1 - dx * dx - dz * dz)
    y = -BODY_R.y * math.sqrt(inside)
    n = Vector((dx / BODY_R.x, y / (BODY_R.y ** 2), dz / BODY_R.z)).normalized()
    return Vector((x, y, z)) + n * out, n


def curve(name, points, mat, depth=0.022):
    cu = bpy.data.curves.new(name, 'CURVE')
    cu.dimensions = '3D'
    cu.bevel_depth = depth
    cu.bevel_resolution = 6
    cu.use_fill_caps = True
    sp = cu.splines.new('BEZIER')
    sp.bezier_points.add(len(points) - 1)
    for bp, p in zip(sp.bezier_points, points):
        bp.co = p
        bp.handle_left_type = bp.handle_right_type = 'AUTO'
    o = bpy.data.objects.new(name, cu)
    bpy.context.collection.objects.link(o)
    o.data.materials.append(mat)
    return o


def face_curve(name, pts2d, mat, out=0.012, depth=0.022, surface=None):
    """A curve drawn on the face: (x, z) points projected onto `surface` (the muzzle or body)."""
    pts = []
    for x, z in pts2d:
        p, _ = (surface or on_surface)(x, z, out)
        pts.append(p)
    return curve(name, pts, mat, depth)


def build(expression):
    expression, _, variant = expression.partition('-')
    clear()
    orange = material('orange', ORANGE, rough=0.65)
    cream = material('cream', CREAM, rough=0.7)
    dark = material('dark', DARK, rough=0.25, coat=0.6)
    ear_tip = material('ear_tip', EAR_TIP, rough=0.6)
    white = material('white', (1, 1, 1, 1), rough=0.2, emission=3.0)
    blush = material('blush', BLUSH, rough=0.8)
    mouth_in = material('mouth_in', MOUTH_IN, rough=0.6)
    tongue = material('tongue', TONGUE, rough=0.6)

    body = ball('body', BODY_C, BODY_R, orange, seg=64)

    # Cream belly and muzzle.
    ball('belly', (0, -0.42, 0.62), (0.66, 0.55, 0.52), cream)
    muzzle_c = Vector((0, -0.72, 0.86))
    muzzle_r = Vector((0.38, 0.36, 0.24))
    ball('muzzle', muzzle_c, muzzle_r, cream)

    def on_muzzle(x, z, out=0.0):
        dx = x / muzzle_r.x
        dz = (z - muzzle_c.z) / muzzle_r.z
        inside = max(0.0, 1 - dx * dx - dz * dz)
        y = muzzle_c.y - muzzle_r.y * math.sqrt(inside)
        n = Vector((dx / muzzle_r.x, (y - muzzle_c.y) / (muzzle_r.y ** 2), dz / muzzle_r.z)).normalized()
        return Vector((x, y, z)) + n * out, n

    # A fox's orange bridge running down the white muzzle to the nose.
    ball('bridge', (0, -0.72, 1.0), (0.17, 0.4, 0.13), orange)
    nose_p = Vector((0, -1.13, 0.97))
    ball('nose', nose_p, (0.085, 0.06, 0.065), dark)
    ball('nose_hl', nose_p + Vector((-0.025, -0.05, 0.03)), (0.02, 0.012, 0.014), white, seg=16)

    # Ears: cones leaning out, with a dark tip and a cream inside.
    for side in (-1, 1):
        base = Vector((0.48 * side, -0.2, 1.88))
        tilt = math.radians(24) * side
        bpy.ops.mesh.primitive_cone_add(vertices=48, radius1=0.38, radius2=0.03, depth=1.0,
                                        location=base, rotation=(math.radians(-6), tilt, 0))
        ear = bpy.context.object
        ear.name = f'ear{side}'
        ear.scale = (1, 0.8, 1)
        ear.data.materials.append(orange)
        smooth(ear, 2)
        # Tip
        tip_loc = base + Vector((0.25 * side, 0.0, 0.33))
        bpy.ops.mesh.primitive_cone_add(vertices=48, radius1=0.2, radius2=0.015, depth=0.42,
                                        location=tip_loc, rotation=(math.radians(-6), tilt, 0))
        tip = bpy.context.object
        tip.scale = (1.08, 0.85, 1)
        tip.data.materials.append(ear_tip)
        smooth(tip, 2)
        # Inside
        bpy.ops.mesh.primitive_cone_add(vertices=48, radius1=0.24, radius2=0.02, depth=0.52,
                                        location=base + Vector((-0.02 * side, -0.2, -0.1)), rotation=(math.radians(-6), tilt, 0))
        inner = bpy.context.object
        inner.scale = (1, 0.35, 1)
        inner.data.materials.append(cream)
        smooth(inner, 2)

    # Feet and paws.
    for side in (-1, 1):
        ball(f'foot{side}', (0.42 * side, -0.32, 0.12), (0.26, 0.32, 0.14), ear_tip)
        ball(f'paw{side}', (0.86 * side, -0.38, 0.72), (0.17, 0.17, 0.22), orange, rot=(0, math.radians(-20 * side), 0))

    # Tail: one smooth, thick curve that tapers, with a cream tip.
    cu = bpy.data.curves.new('tail', 'CURVE')
    cu.dimensions = '3D'
    cu.bevel_depth = 0.3
    cu.bevel_resolution = 8
    cu.use_fill_caps = True
    sp = cu.splines.new('BEZIER')
    path = [((-0.55, 0.45, 0.35), 0.55), ((-1.05, 0.55, 0.55), 0.95), ((-1.25, 0.6, 1.0), 0.9), ((-1.15, 0.6, 1.38), 0.55)]
    sp.bezier_points.add(len(path) - 1)
    for bp, (co, radius) in zip(sp.bezier_points, path):
        bp.co = co
        bp.radius = radius
        bp.handle_left_type = bp.handle_right_type = 'AUTO'
    tail = bpy.data.objects.new('tail', cu)
    bpy.context.collection.objects.link(tail)
    tail.data.materials.append(orange)
    ball('tail_tip', (-1.17, 0.6, 1.36), (0.2, 0.2, 0.24), cream)

    # Eyes, by expression.
    eye_z = 1.2
    eye_x = 0.33

    def eye_ball(side, dx=0.0, dz=0.0, squash=1.0):
        p, n = on_surface(eye_x * side, eye_z, -0.02)
        e = ball(f'eye{side}', p, (0.11, 0.07, 0.14 * squash), dark)
        h1, _ = on_surface(eye_x * side - 0.035 + dx, eye_z + 0.05 + dz, 0.06)
        ball(f'eye_hl{side}', h1, (0.03, 0.018, 0.036), white, seg=16)
        return e

    def brow(side, inner_up):
        # A short soft line above the eye; inner_up > 0 lifts the inner end (worried).
        x0 = eye_x * side
        pts = [(x0 + 0.13 * side, eye_z + 0.22), (x0, eye_z + 0.23 + inner_up * 0.4), (x0 - 0.12 * side, eye_z + 0.22 + inner_up)]
        face_curve(f'brow{side}', pts, dark, out=0.01, depth=0.02)

    if variant == 'blink' and expression != 'happy':
        # Closed for a moment: a soft line curving down.
        for side in (-1, 1):
            x0 = eye_x * side
            face_curve(f'eye{side}', [(x0 - 0.11, eye_z + 0.01), (x0, eye_z - 0.035), (x0 + 0.11, eye_z + 0.01)], dark, out=0.01, depth=0.026)
        if expression == 'thinking':
            brow(1, 0.06)
        elif expression == 'hmm':
            for side in (-1, 1):
                brow(side, 0.07)
    elif expression == 'happy':
        for side in (-1, 1):
            x0 = eye_x * side
            face_curve(f'eye{side}', [(x0 - 0.12, eye_z - 0.03), (x0, eye_z + 0.1), (x0 + 0.12, eye_z - 0.03)], dark, out=0.01, depth=0.03)
    elif expression == 'thinking':
        for side in (-1, 1):
            eye_ball(side, dx=0.03, dz=0.04)
        brow(1, 0.06)
    elif expression == 'hmm':
        for side in (-1, 1):
            eye_ball(side, squash=0.85)
            brow(side, 0.07)
    else:
        for side in (-1, 1):
            eye_ball(side)

    # Mouth, drawn on the muzzle under the nose.
    if variant == 'talk':
        # Open, mid-word: a dark oval with the tongue showing.
        w, h = {'happy': (0.15, 0.085), 'hmm': (0.1, 0.06)}.get(expression, (0.12, 0.075))
        p, _ = on_muzzle(0, 0.8, -0.02)
        ball('mouth', p, (w, 0.06, h), mouth_in)
        t, _ = on_muzzle(0, 0.775, -0.008)
        ball('tongue', t, (w * 0.6, 0.04, h * 0.45), tongue)
    elif expression == 'happy':
        # Open smile: a dark half-disc with a tongue.
        face_curve('smile', [(-0.17, 0.87), (-0.09, 0.79), (0, 0.765), (0.09, 0.79), (0.17, 0.87)], dark, depth=0.028, surface=on_muzzle)
        t, _ = on_muzzle(0, 0.765, -0.012)
        ball('tongue', t, (0.06, 0.035, 0.04), tongue)
    elif expression == 'thinking':
        face_curve('mouth', [(-0.03, 0.80), (0.07, 0.81), (0.14, 0.83)], dark, surface=on_muzzle)
    elif expression == 'hmm':
        face_curve('mouth', [(-0.12, 0.80), (-0.05, 0.825), (0.03, 0.80), (0.11, 0.82)], dark, surface=on_muzzle)
    else:
        # A small "w" smile from the nose.
        face_curve('mouth', [(-0.14, 0.86), (-0.07, 0.8), (0, 0.86), (0.07, 0.8), (0.14, 0.86)], dark, surface=on_muzzle)

    if expression == 'thinking':
        # A paw raised to the chin.
        for o in list(bpy.data.objects):
            if o.name == 'paw1':
                bpy.data.objects.remove(o)
        ball('paw_chin', (0.32, -0.85, 0.62), (0.16, 0.15, 0.15), orange)

    return body


def lights_and_camera():
    scene = bpy.context.scene
    cam_data = bpy.data.cameras.new('cam')
    cam = bpy.data.objects.new('cam', cam_data)
    scene.collection.objects.link(cam)
    if FRAMING == 'face':
        cam_data.lens = 105
        cam.location = (-1.6, -6.6, 2.1)
        target = Vector((0.0, 0, 1.36))
    else:
        cam_data.lens = 70
        cam.location = (-2.2, -6.4, 2.25)
        target = Vector((0.05, 0, 1.08))
    cam.rotation_euler = (target - cam.location).to_track_quat('-Z', 'Y').to_euler()
    scene.camera = cam

    def area(name, loc, energy, size, color=(1, 1, 1)):
        d = bpy.data.lights.new(name, 'AREA')
        d.energy = energy
        d.size = size
        d.color = color
        o = bpy.data.objects.new(name, d)
        scene.collection.objects.link(o)
        o.location = loc
        o.rotation_euler = (Vector((0, 0, 1)) - Vector(loc)).to_track_quat('-Z', 'Y').to_euler()

    area('key', (-3.5, -4.5, 5), 420, 4, (1, 0.96, 0.9))
    area('fill', (4, -3.5, 2), 125, 5, (1, 0.96, 0.92))
    area('rim', (2.5, 4, 4), 600, 3, (1, 0.85, 0.7))

    world = bpy.data.worlds.new('w') if not scene.world else scene.world
    scene.world = world
    world.use_nodes = True
    bg = world.node_tree.nodes.get('Background')
    bg.inputs[0].default_value = (0.55, 0.55, 0.6, 1)
    bg.inputs[1].default_value = 0.35


def render(out, size):
    scene = bpy.context.scene
    engines = [e.identifier for e in bpy.types.RenderSettings.bl_rna.properties['engine'].enum_items]
    scene.render.engine = 'BLENDER_EEVEE_NEXT' if 'BLENDER_EEVEE_NEXT' in engines else ('BLENDER_EEVEE' if 'BLENDER_EEVEE' in engines else 'CYCLES')
    if scene.render.engine == 'CYCLES':
        scene.cycles.samples = 96
    scene.render.film_transparent = True
    scene.render.resolution_x = size
    scene.render.resolution_y = size
    scene.render.image_settings.file_format = 'PNG'
    scene.render.image_settings.color_mode = 'RGBA'
    scene.view_settings.view_transform = 'Standard'
    scene.view_settings.look = 'None'
    scene.render.filepath = out
    bpy.ops.render.render(write_still=True)


build(EXPRESSION)
lights_and_camera()
render(OUT, SIZE)
