#version 450
#extension GL_ARB_separate_shader_objects : require
#include <chroma:lighting.glsl>
#include <chroma:shadow_config.glsl>

uniform sampler2D MatDecSampler;
uniform sampler2D AtlasSampler;

void main() {
    gl_Position = vec4(2.0, 2.0, 2.0, 1.0);
#if CHROMA_SHADOWS_ENABLED
    if (!chromaMdValid(MatDecSampler, 0)) return;
    int lamps = min(int(chromaMdBits(MatDecSampler, 42)), CHROMA_LAMPS);
    if (lamps <= 0) return;
    float rows = float((lamps + 15) / 16) * float(CHROMA_SHADOW_MAP_SIZE);
    float height = min(rows / float(textureSize(AtlasSampler, 0).y), 1.0);
    vec2 uv = vec2((gl_VertexIndex << 1) & 2, gl_VertexIndex & 2);
    gl_Position = vec4(uv.x * 2.0 - 1.0, uv.y * height * 2.0 - 1.0, uv.y, 1.0);
    // Clip the triangle at UV.y=1, retaining exactly the active atlas rows.
    // Inactive rows are persistent but never sampled by the current light list.
#endif
}
