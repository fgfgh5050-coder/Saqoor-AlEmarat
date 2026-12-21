extends Node3D

var falcon: Node3D
var timer := 0.0

func _ready():
    create_desert()
    create_camp()
    create_falcon()
    create_camera()

func create_desert():
    var ground = MeshInstance3D.new()
    var mesh = PlaneMesh.new()
    mesh.size = Vector2(120, 120)
    ground.mesh = mesh

    var mat = StandardMaterial3D.new()
    mat.albedo_color = Color(0.65, 0.45, 0.25)
    ground.material_override = mat
    add_child(ground)

func create_camp():
    var tent = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = Vector3(6, 3, 4)
    tent.mesh = mesh
    tent.position = Vector3(0, 1.5, -5)

    var mat = StandardMaterial3D.new()
    mat.albedo_color = Color(0.25, 0.12, 0.08)
    tent.material_override = mat
    add_child(tent)

func create_falcon():
    falcon = Node3D.new()
    falcon.position = Vector3(0, 3, 1)
    add_child(falcon)

    var body = MeshInstance3D.new()
    var mesh = SphereMesh.new()
    body.mesh = mesh
    body.scale = Vector3(0.5, 0.3, 0.8)

    var mat = StandardMaterial3D.new()
    mat.albedo_color = Color(0.3, 0.18, 0.1)
    body.material_override = mat
    falcon.add_child(body)

func create_camera():
    var camera = Camera3D.new()
    camera.position = Vector3(0, 8, 15)
    camera.rotation_degrees = Vector3(-25, 0, 0)
    camera.current = true
    add_child(camera)

func _process(delta):
    timer += delta
    if falcon:
        falcon.position.y = 3 + sin(timer * 2) * 0.2
