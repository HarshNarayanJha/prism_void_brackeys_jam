@tool
extends EditorScenePostImport

const TARGET_LAYER = 2

func _post_import(scene):
    var new_root := StaticBody3D.new()
    new_root.name = scene.name
    new_root.collision_layer = TARGET_LAYER
    new_root.collision_mask = 0

    var meshes: Array[MeshInstance3D] = []
    _find_meshes(scene, meshes)

    for mesh_instance in meshes:
        # 1. Clear the old owner BEFORE moving it to prevent Godot warnings
        mesh_instance.owner = null
        mesh_instance.get_parent().remove_child(mesh_instance)

        # 2. Add to the new root and assign the new owner
        new_root.add_child(mesh_instance)
        mesh_instance.owner = new_root

        # 3. Generate the collision shape
        if mesh_instance.mesh:
            var col_shape := CollisionShape3D.new()
            col_shape.shape = mesh_instance.mesh.create_convex_shape(true, true)
            col_shape.name = "CollisionShape3D"

            new_root.add_child(col_shape)
            col_shape.owner = new_root

    # 4. Safely delete the old root scene to prevent memory leaks and hierarchy errors
    scene.free()

    return new_root

func _find_meshes(node, array):
    if node is MeshInstance3D:
        array.append(node)
    for child in node.get_children():
        _find_meshes(child, array)
