#version 330
#extension GL_ARB_separate_shader_objects : require

#include <hpww:grayscale_settings.glsl>

uniform sampler2D InSampler;
layout(location = 0) in vec2 texCoord;
layout(location = 1) flat in float grayBlend;
layout(location = 0) out vec4 fragColor;

void main() {
    vec4 scene = texture(InSampler, texCoord);
    float gray = dot(scene.rgb, vec3(0.2126, 0.7152, 0.0722));
    float strength = clamp(HPWW_GRAYSCALE_STRENGTH, 0.0, 1.0) * grayBlend;
    fragColor = vec4(mix(scene.rgb, vec3(gray), strength), scene.a);
}
