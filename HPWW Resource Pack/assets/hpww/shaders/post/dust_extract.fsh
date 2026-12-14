#version 450
#extension GL_ARB_separate_shader_objects : require
#include <hpww:dust_glow.glsl>

uniform sampler2D InSampler;
uniform sampler2D InDepthSampler;
layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

vec3 hpwwDustEmission(ivec2 pixel, ivec2 last, float alpha) {
    if (any(greaterThanEqual(pixel, last)) || !hpwwIsDustGlowTag(alpha)) return vec3(0.0);
    float depth = texelFetch(InDepthSampler, pixel, 0).r;
    if (!(depth > 0.000001 && depth < 0.999999)) return vec3(0.0);
    return texelFetch(InSampler, pixel, 0).rgb;
}

void main() {
    vec3 emission = vec3(0.0);
#if HPWW_DUST_BLOOM_ENABLED
    ivec2 size = textureSize(InSampler, 0);
    const vec2 bloomSize = vec2(512.0, 288.0);
    ivec2 first = ivec2(floor(floor(gl_FragCoord.xy) * vec2(size) / bloomSize));
    ivec2 last = min(size, max(first + 1,
        ivec2(floor((floor(gl_FragCoord.xy) + 1.0) * vec2(size) / bloomSize))));
    vec2 inverseSize = 1.0 / vec2(size);
    // Gather four tags together; empty quads never fetch RGB or depth. Retain
    // the complete footprint so tiny moving particles still cannot disappear.
    for (int y = first.y; y < last.y; y += 2) {
        for (int x = first.x; x < last.x; x += 2) {
            ivec2 pixel = ivec2(x, y);
            vec4 alpha = textureGather(InSampler, (vec2(pixel) + 1.0) * inverseSize, 3);
            if (!any(lessThan(abs(alpha - HPWW_DUST_GLOW_TAG), vec4(0.5 / 255.0)))) continue;
            emission = max(emission, hpwwDustEmission(pixel, last, alpha.w));
            emission = max(emission, hpwwDustEmission(pixel + ivec2(1, 0), last, alpha.z));
            emission = max(emission, hpwwDustEmission(pixel + ivec2(0, 1), last, alpha.x));
            emission = max(emission, hpwwDustEmission(pixel + ivec2(1, 1), last, alpha.y));
        }
    }
#endif
    fragColor = vec4(emission, 1.0);
}
