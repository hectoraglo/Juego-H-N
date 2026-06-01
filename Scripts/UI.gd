extends CanvasLayer

var coins = 0

var corazon1
var corazon2
var corazon3

var niveles = {
	"mundo": "res://scenes/mundo2.tscn",
	"mundo2": "res://scenes/mundo3.tscn",
	"mundo3": "res://scenes/mundo4.tscn",
	"mundo4": "res://scenes/mundo5.tscn",
	"mundo5": "res://scenes/mundo6.tscn",
	"mundo6": "res://scenes/mundo7.tscn",
	"mundo7": "res://scenes/mundo8.tscn",
	"mundo8": "res://scenes/final.tscn",
}

func _ready():
	yield(get_tree(), "idle_frame")
	for coin in get_tree().get_nodes_in_group("coins"):
		coin.connect("coinCollected", self, "handleCoinCollected")
	$CoinsCollectedText.text = String(coins)
	corazon1 = get_node("corazon1")
	corazon2 = get_node("corazon2")
	corazon3 = get_node("corazon3")
	
func handleCoinCollected():
	print("Coin Collected")
	coins+=1
	$CoinsCollectedText.text = String(coins)
	if coins==4:
		var escena_actual = get_tree().current_scene.filename.get_file().get_basename()
		if niveles.has(escena_actual):
			get_tree().change_scene(niveles[escena_actual])
	
func handleHearts(var lifes):
	
	if lifes==0:
		corazon1.visible =false
		
	if lifes==1:
		corazon2.visible =false
		
	if lifes==2:
		corazon3.visible =false

