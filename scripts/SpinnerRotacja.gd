extends Node2D

@export var wymagane_obroty: float = 5.0
@export var maks_obroty_na_sekunde: float = 8.0

var czy_kreci: bool = false
var ostatni_kat: float = 0.0
var suma_obrotu: float = 0.0
var zaliczone_obroty: int = 0

func _ready() -> void:
	position = get_viewport_rect().size / 2 

func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_accept") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var aktualny_kat = (get_global_mouse_position() - global_position).angle()
		
		if not czy_kreci:
			czy_kreci = true
			ostatni_kat = aktualny_kat
			return
		
		var roznica_kata = wrapf(aktualny_kat - ostatni_kat, -PI, PI)
		var maks_roznica = maks_obroty_na_sekunde * TAU * delta
		roznica_kata = clamp(roznica_kata, -maks_roznica, maks_roznica)
		
		suma_obrotu += abs(roznica_kata)
		rotation += roznica_kata
		ostatni_kat = aktualny_kat
		
		var obecne_obroty = int(suma_obrotu / TAU)
		if obecne_obroty > zaliczone_obroty:
			zaliczone_obroty = obecne_obroty
			print("Zaliczone obroty: ", zaliczone_obroty, " / ", wymagane_obroty)
			if zaliczone_obroty >= wymagane_obroty:
				print("Spinner zaliczony!")
				
			# tutaj się doda że im więcej obrotów tym bardziej nakręcona będzie ta korbka
			# i jakiś boost do prędkości podstawowej czy coś się da itp. 
	else:
		czy_kreci = false
