#version 330
#extension GL_ARB_separate_shader_objects : require
#include <minecraft:globals.glsl>
#include <hpww:grayscale_settings.glsl>
#include <hpww:grayscale_state.glsl>

uniform sampler2D HistorySampler;
layout(location = 0) out vec4 fragColor;

void main() {
    int word = int(gl_FragCoord.x);
    if (word == 0) {
        fragColor = grayscalePackFloat(GameTime);
    } else if (word == 1) {
        float progress = 0.0;
        if (texelFetch(HistorySampler, ivec2(2, 0), 0).r > 0.5) {
            float delta = GameTime - grayscaleReadFloat(HistorySampler, 0);
            if (delta < -0.5) delta += 1.0;
            float seconds = max(delta, 0.0) * 1200.0;
            float duration = clamp(HPWW_GRAYSCALE_FADE_SECONDS, 0.05, 2.0);
            progress = min(1.0, grayscaleReadFloat(HistorySampler, 1) + seconds / duration);
        }
        fragColor = grayscalePackFloat(progress);
    } else {
        fragColor = vec4(1.0);
    }
}
