#ifndef CHROMA_FAST_LIGHTING_GLSL
#define CHROMA_FAST_LIGHTING_GLSL

// Fixed budget for bursts. The full packet catalog is still decoded and cleaned.
#define CHROMA_FAST_LIGHT_BUDGET 12

float chromaFastDepthCode(float depth) {
    return clamp(1.0 + log2(max(depth, 0.000001)) * 0.05, 0.0, 1.0);
}

#endif
