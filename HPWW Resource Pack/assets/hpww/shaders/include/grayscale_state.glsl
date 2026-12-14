// The 3x1 persistent RGBA8 target stores a clock, progress, and initialization flag.
vec4 grayscalePackFloat(float value) {
    uint bits = floatBitsToUint(value);
    return vec4((uvec4(bits) >> uvec4(0u, 8u, 16u, 24u)) & 255u) / 255.0;
}

float grayscaleReadFloat(sampler2D state, int word) {
    uvec4 b = uvec4(round(texelFetch(state, ivec2(word, 0), 0) * 255.0));
    return uintBitsToFloat(b.x | (b.y << 8u) | (b.z << 16u) | (b.w << 24u));
}
