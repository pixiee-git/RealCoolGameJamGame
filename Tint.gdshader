shader_type canvas_item;
uniform sampler2D SCREEN: hint_screen_texture;
uniform vec4 TintCol1: source_color;
uniform vec4 TintCol2: source_color;
uniform vec4 TintCol3: source_color;
uniform vec4 TintCol4: source_color;
uniform vec4 RefCol1: source_color;
uniform vec4 RefCol2: source_color;
uniform vec4 RefCol3: source_color;
uniform vec4 RefCol4: source_color;
void fragment() {
	
	COLOR = texture(SCREEN,SCREEN_UV);
	if (COLOR == RefCol1) {
		COLOR = TintCol1;
	}
	if (COLOR == RefCol2) {
		COLOR = TintCol2;
	}
	if (COLOR == RefCol3) {
		COLOR = TintCol3;
	}
	if (COLOR == RefCol4) {
		COLOR = TintCol4;
	}
}
