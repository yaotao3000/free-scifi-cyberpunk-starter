extends Control

# Load shared assets from the extracted pack. No editor import required.
var base := ProjectSettings.globalize_path("res://").path_join("..").simplify_path()
var catalog: Dictionary
var skins := []
var displays := []
var locations := []
var people := []
var sounds := []
var labels := [[], []]
var player := AudioStreamPlayer.new()
var skin := 0
var place := 0
var crew := 0
var playing := -1
var panel: ImageTexture
var image: Image
var hover := -1
var regions := [Rect2(42,767,484,82), Rect2(543,767,446,82), Rect2(1006,767,446,82), Rect2(1469,767,411,82)]

func read_image(path: String) -> Image:
    var im := Image.load_from_file(base.path_join(path))
    assert(im != null and not im.is_empty())
    im.convert(Image.FORMAT_RGBA8)
    return im

func _ready():
    catalog = JSON.parse_string(FileAccess.get_file_as_string("res://catalog.json"))
    for i in range(catalog.themes.size()):
        var res = load(base.path_join("ui/"+catalog.themes[i]+"/theme.tres"))
        assert(res != null and res.get_stylebox_list("Console").size() == 53)
        assert(res.get_stylebox("normal","Button").texture.get_width() == 216)
        skins.append(res)
        locations.append(read_image(catalog.scenes[i]))
        var face := read_image(catalog.calls[i])
        face.resize(300,300,Image.INTERPOLATE_LANCZOS)
        people.append(face)
        displays.append(read_image("godot/hud%d.png" % i))
        for j in 2:
            labels[j].append(read_image("godot/label%d_%d.png" % [j,i]))
    for i in 8:
        var wav := AudioStreamWAV.load_from_file(base.path_join(catalog.audio[i]))
        assert(wav != null and wav.get_length() > 0)
        if i == 7:
            wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
            wav.loop_end = int(wav.get_length()*wav.mix_rate)
        sounds.append(wav)
        regions.append(Rect2(63+i*225,899,215,114))
    add_child(player)
    player.volume_db = -5
    player.finished.connect(stop_audio)
    refresh()
    if "--verify" in OS.get_cmdline_user_args():
        verify()

func overlay(a: Image, x: int, y: int):
    image.blend_rect(a, Rect2i(Vector2i.ZERO,a.get_size()),Vector2i(x,y))

func refresh():
    theme = skins[skin]
    image = locations[place].duplicate()
    overlay(displays[skin],0,0)
    overlay(people[crew],61,249)
    for j in 2:
        var caption: Image = labels[j][place if j == 0 else crew].duplicate()
        if skin == 3:
            var mask := caption.duplicate() as Image
            mask.fill(Color("103246"))
            for y in 60:
                for x in 340:
                    var color := mask.get_pixel(x,y)
                    color.a = caption.get_pixel(x,y).a
                    caption.set_pixel(x,y,color)
        overlay(caption,636+j*463,778)
    panel = ImageTexture.create_from_image(image)
    queue_redraw()

func _draw():
    if panel:
        draw_texture(panel,Vector2.ZERO)
    if hover >= 0:
        draw_rect(regions[hover].grow(-5), Color(0.4,0.9,1.0,0.17))
    if playing >= 0:
        draw_rect(regions[playing+4].grow(-6),theme.get_color("font_hover_color","Button"),false,4)

func stop_audio():
    player.stop()
    playing = -1
    queue_redraw()

func act(id: int):
    if id < 0:
        return
    if id == 3:
        stop_audio()
    elif id >= 4:
        playing = id-4
        player.stream = sounds[playing]
        player.play()
        queue_redraw()
    elif skins.size() > 1:
        if id == 0:
            skin = (skin+1)%skins.size()
        if id == 1:
            place = (place+1)%skins.size()
        if id == 2:
            crew = (crew+1)%skins.size()
        refresh()

func _input(event):
    if event is InputEventKey and event.pressed and not event.echo:
        act([KEY_T,KEY_B,KEY_C,KEY_SPACE,KEY_1,KEY_2,KEY_3,KEY_4,KEY_5,KEY_6,KEY_7,KEY_8].find(event.keycode))
    if event is InputEventMouseMotion or event is InputEventMouseButton:
        hover = -1
        for i in regions.size():
            if regions[i].has_point(event.position) and (skins.size()>1 or i>=3):
                hover = i
        queue_redraw()
        if event is InputEventMouseButton and event.pressed and event.button_index==MOUSE_BUTTON_LEFT:
            act(hover)

func verify():
    for i in skins.size():
        assert(skin==i and crew==i and place==i)
        assert(image.save_png(OS.get_cmdline_user_args()[-1].path_join("view%d.png" % i))==OK)
        for id in 3:
            act(id)
    for i in 8:
        act(i+4)
        assert(player.playing)
        await get_tree().process_frame
        act(3)
    print("PASS visuals=", skins.size(), " audio=", sounds.size())
    player.stream = null
    await get_tree().create_timer(0.35).timeout
    get_tree().quit()
