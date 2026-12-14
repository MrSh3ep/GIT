#version 330
#extension GL_ARB_separate_shader_objects : require
#include <minecraft:fullscreen_triangle.glsl>
#include <hpww:grayscale_state.glsl>

uniform sampler2D FadeSampler;
layout(std140) uniform GrayscaleFade {
    int Reverse;
};

layout(location = 0) out vec2 texCoord;
layout(location = 1) flat out float grayBlend;

void main() {
    vec2 position = fullscreen_triangle_position();
    #ifdef RENDERPEARL_DEPTH_IS_ZERO_TO_ONE
    float z = 0.0;
    #else
    float z = -1.0;
    #endif
    gl_Position = vec4(position, z, 1.0);
    texCoord = position * 0.5 + 0.5;
    float progress = grayscaleReadFloat(FadeSampler, 1);
    float blend = smoothstep(0.0, 1.0, progress);
    grayBlend = Reverse != 0 ? 1.0 - blend : blend;
}
