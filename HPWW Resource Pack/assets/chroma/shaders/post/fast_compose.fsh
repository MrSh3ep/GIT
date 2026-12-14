#version 450
#extension GL_ARB_separate_shader_objects : require
#include <chroma:auto_read.glsl>
#include <chroma:fast_lighting.glsl>
#include <hpww:dust_glow.glsl>

uniform sampler2D InSampler;
uniform sampler2D InDepthSampler;
uniform sampler2D CatalogSampler;
uniform sampler2D LightSampler;
layout(location = 0) in vec2 texCoord;
layout(location = 1) flat in int lightCount;
layout(location = 7) flat in int lastAddress;
layout(location = 8) flat in vec4 lightRect;
layout(location = 0) out vec4 fragColor;

void main() {
    ivec2 pixel = ivec2(gl_FragCoord.xy);
    vec4 scene = texelFetch(InSampler, pixel, 0);
    fragColor = vec4(scene.rgb, 1.0);
    if (lastAddress < 0) return;

    ivec2 size = textureSize(InSampler, 0);
    int address = chromaRawAddressAtPixel(pixel, size);
    int cleanY = -1;
    if (chromaAutoHeaderPixel(pixel, size)) cleanY = size.y - 2;
    else if (address >= 0 && address <= lastAddress && chromaCatalogHas(CatalogSampler, address))
        cleanY = chromaAutoOrigin(address, size).y - 1;
    if (cleanY >= 0) {
        pixel.y = max(cleanY, 0);
        scene = texelFetch(InSampler, pixel, 0);
        fragColor.rgb = scene.rgb;
    }

    if (lightCount == 0 || hpwwIsParticleDepthTag(scene.a)) return;
    vec2 uv = (vec2(pixel) + 0.5) / vec2(size);
    ivec2 lightSize = textureSize(LightSampler, 0);
    vec2 margin = 1.0 / vec2(lightSize);
    if (any(lessThan(uv, lightRect.xy - margin)) ||
            any(greaterThan(uv, lightRect.zw + margin))) return;
    vec3 light = texture(LightSampler, uv).rgb;
    if (max(light.r, max(light.g, light.b)) <= 0.001) return;
    float depth = texelFetch(InDepthSampler, pixel, 0).r;
    if (depth <= 0.000001 || depth >= 0.999999) return;

    // Match the nearest light sample's depth before applying the smoothed tint.
    // This rejects low-resolution color from surfaces across a depth edge.
    float refDepth = texelFetch(LightSampler, ivec2(uv * vec2(lightSize)), 0).a;
    float matchDepth = 1.0 - smoothstep(0.006, 0.02, abs(chromaFastDepthCode(depth) - refDepth));
    fragColor.rgb += (0.055 + 0.82 * scene.rgb) * light * matchDepth;
}
