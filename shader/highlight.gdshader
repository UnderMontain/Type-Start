shader_type canvas_item;

uniform float time_scale : hint_range(0.0, 10.0) = 1.0;
uniform float distortion_strength : hint_range(0.0, 1.0) = 0.08;
uniform float noise_scale : hint_range(1.0, 200.0) = 40.0;
uniform float dissolve : hint_range(0.0, 1.0) = 0.0; // 0 = visible, 1 = desaparecido
uniform float rgb_split : hint_range(0.0, 0.02) = 0.004;
uniform float scanline_intensity : hint_range(0.0, 2.0) = 0.4;

float random(vec2 uv) {
    return fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
    vec2 uv = UV;
    float t = TIME * time_scale;

    // Bandas horizontales que se desplazan (glitch)
    float band = floor(uv.y * noise_scale);
    float n = random(vec2(band, floor(t * 12.0)));
    float offset = (n - 0.5) * distortion_strength * dissolve;
    uv.x += offset;

    // Separación de canales RGB (más fuerte cuanto más "dissolve")
    float split = rgb_split * (0.3 + dissolve * 2.0);
    vec4 col;
    col.r = texture(TEXTURE, uv + vec2(split, 0.0)).r;
    col.g = texture(TEXTURE, uv).g;
    col.b = texture(TEXTURE, uv - vec2(split, 0.0)).b;
    col.a = texture(TEXTURE, uv).a;

    // Scanlines
    float scan = sin(uv.y * 900.0) * scanline_intensity * dissolve;
    col.rgb -= scan;

    // Ruido tipo "estática" que va comiendo el texto
    float staticNoise = random(uv * noise_scale + t * 3.0);
    float cutout = step(dissolve, staticNoise);
    col.a *= cutout;

    COLOR = col;
}