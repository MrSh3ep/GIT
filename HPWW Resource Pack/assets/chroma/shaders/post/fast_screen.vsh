#version 450
#extension GL_ARB_separate_shader_objects : require
#include <chroma:lighting.glsl>
#include <chroma:fast_lighting.glsl>

uniform sampler2D MatDecSampler;
layout(location = 0) out vec2 texCoord;
layout(location = 1) flat out int lightCount;
layout(location = 2) flat out mat4 invProjection;
layout(location = 6) flat out vec3 eyeDown;
layout(location = 7) flat out int lastAddress;
layout(location = 8) flat out vec4 lightRect;

vec4 projectedBounds(mat4 projection, vec3 source, float radius) {
    vec4 clip = projection * vec4(source, 1.0);
    vec3 rows = radius * vec3(
        length(vec3(projection[0][0], projection[1][0], projection[2][0])),
        length(vec3(projection[0][1], projection[1][1], projection[2][1])),
        length(vec3(projection[0][3], projection[1][3], projection[2][3])));
    if (clip.w + rows.z <= 0.0) return vec4(1.0, 1.0, 0.0, 0.0);
    if (clip.w <= rows.z) return vec4(0.0, 0.0, 1.0, 1.0);
    // Bound both ratios with positive W, including the off-axis near edge.
    vec2 low = clip.xy - rows.xy;
    vec2 high = clip.xy + rows.xy;
    float nearW = clip.w - rows.z;
    float farW = clip.w + rows.z;
    return 0.5 + 0.5 * vec4(min(low / nearW, low / farW), max(high / nearW, high / farW));
}

void main() {
    texCoord = vec2((gl_VertexIndex << 1) & 2, gl_VertexIndex & 2);
    gl_Position = vec4(texCoord * 2.0 - 1.0, 0.0, 1.0);
    lightCount = 0;
    lastAddress = -1;
    invProjection = mat4(1.0);
    eyeDown = vec3(0.0, -1.0, 0.0);
    lightRect = vec4(1.0, 1.0, 0.0, 0.0);
    if (!chromaMdValid(MatDecSampler, 0)) return;
    lastAddress = int(chromaMdBits(MatDecSampler, 43));
    lightCount = min(int(chromaMdBits(MatDecSampler, 42)), CHROMA_FAST_LIGHT_BUDGET);
    if (lightCount > 0) {
        invProjection = chromaMdInvProj(MatDecSampler, 0);
        eyeDown = normalize(chromaMdRot(MatDecSampler, 0) * eyeDown);
        mat4 projection;
        for (int i = 0; i < 16; ++i) projection[i / 4][i % 4] = chromaMdFloat(MatDecSampler, 1 + i);
        for (int k = 0; k < lightCount; ++k) {
            if (!chromaMdLampOn(MatDecSampler, k)) continue;
            vec4 bounds = projectedBounds(projection, chromaMdLampEyeOf(MatDecSampler, k),
                max(chromaMdLampRadiusOf(MatDecSampler, k) * CHROMA_RADIUS_GAIN, 0.001));
            lightRect = vec4(min(lightRect.xy, bounds.xy), max(lightRect.zw, bounds.zw));
        }
    }
}
