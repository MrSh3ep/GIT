#version 450
#extension GL_ARB_separate_shader_objects : require
#include <chroma:lighting.glsl>
#include <chroma:fast_lighting.glsl>
#include <chroma:auto_read.glsl>
#include <hpww:dust_glow.glsl>

uniform sampler2D InDepthSampler;
uniform sampler2D SceneSampler;
uniform sampler2D MatDecSampler;
uniform sampler2D ColorSampler;
uniform sampler2D CatalogSampler;
layout(location = 0) in vec2 texCoord;
layout(location = 1) flat in int lightCount;
layout(location = 2) flat in mat4 invProjection;
layout(location = 6) flat in vec3 eyeDown;
layout(location = 7) flat in int lastAddress;
layout(location = 8) flat in vec4 lightRect;
layout(location = 0) out vec4 fragColor;

float chromaCone(int shape, int lamp, vec3 fromLamp) {
    if (shape == 0) return 1.0;
    vec3 dir = normalize(fromLamp);
    if (shape == 4) return smoothstep(0.0, float(DOME_EDGE), dot(dir, eyeDown));
    float cone = dot(dir, -chromaMdLampFacingOf(MatDecSampler, lamp));
    if (shape == 1) return smoothstep(SPOT_NARROW_COS_OUTER, SPOT_NARROW_COS_INNER, cone);
    if (shape == 3) return smoothstep(SPOT_WIDE_COS_OUTER, SPOT_WIDE_COS_INNER, cone);
    return smoothstep(SPOT_COS_OUTER, SPOT_COS_INNER, cone);
}

void main() {
    fragColor = vec4(0.0);
    if (lightCount == 0 || any(lessThan(texCoord, lightRect.xy)) ||
            any(greaterThan(texCoord, lightRect.zw))) return;

    ivec2 size = textureSize(InDepthSampler, 0);
    ivec2 pixel = clamp(ivec2(texCoord * vec2(size)), ivec2(0), size - 1);
    float depth = texelFetch(InDepthSampler, pixel, 0).r;
    if (depth <= 0.000001 || depth >= 0.999999) return;
    if (hpwwIsParticleDepthTag(texelFetch(SceneSampler, pixel, 0).a)) return;
    if (chromaAutoHeaderPixel(pixel, size)) return;
    int address = chromaRawAddressAtPixel(pixel, size);
    if (address >= 0 && address <= lastAddress && chromaCatalogHas(CatalogSampler, address)) return;

    vec2 centre = (vec2(pixel) + 0.5) / vec2(size);
    vec4 hEye = invProjection * vec4(centre * 2.0 - 1.0, depth, 1.0);
    vec3 receiver = hEye.xyz / hEye.w;
    vec3 light = vec3(0.0);
    for (int k = 0; k < lightCount; ++k) {
        if (!chromaMdLampOn(MatDecSampler, k)) continue;
        vec3 fromLamp = receiver - chromaMdLampEyeOf(MatDecSampler, k);
        float radius = max(chromaMdLampRadiusOf(MatDecSampler, k) * CHROMA_RADIUS_GAIN, 0.001);
        float ratioSq = dot(fromLamp, fromLamp) / (radius * radius);
        if (ratioSq >= 1.0) continue;

        float falloff = 1.0 - smoothstep(FALLOFF_CORE * FALLOFF_CORE, 1.0, ratioSq);
        float cone = ratioSq < 0.000001 ? 1.0 : chromaCone(chromaMdLampShapeOf(MatDecSampler, k), k, fromLamp);
        float power = max(chromaMdRenderIntensity(MatDecSampler, k) * INTENSITY_GAIN * LIGHT_STRENGTH, 0.0);
        light += texelFetch(ColorSampler, ivec2(k, 0), 0).rgb * (0.12 * power * falloff * cone);
    }
    fragColor = vec4(min(light, vec3(1.0)), chromaFastDepthCode(depth));
}
