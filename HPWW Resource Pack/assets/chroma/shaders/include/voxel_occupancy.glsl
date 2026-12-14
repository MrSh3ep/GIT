#ifndef CHROMA_VOXEL_OCCUPANCY
#define CHROMA_VOXEL_OCCUPANCY

bool chromaSurfaceCellOccupied(sampler2D volume, ivec2 record) {
    vec2 inverseSize = 1.0 / vec2(textureSize(volume, 0));
    vec4 first = textureGather(volume, (vec2(record) + 1.0) * inverseSize, 3);
    vec4 last = textureGather(volume, (vec2(record) + vec2(3.0, 1.0)) * inverseSize, 3);
    // Plain gathers need no optional Vulkan extended-gather feature.
    uvec4 alpha = uvec4(vec4(first.wz, last.wz) * 255.0 + 0.5);
    // Four adjacent records: overflow is occupied; invalid records are empty.
    if (any(notEqual(alpha & uvec4(128u), uvec4(0u)))) return true;
    uvec4 valid = alpha & uvec4(64u);
    if (any(notEqual(valid * (alpha & uvec4(63u)), uvec4(0u)))) return true;
    // A valid plane with no high mask bits may still have lower mask bits.
    for (int slot = 0; slot < 4; ++slot) {
        if (valid[slot] == 0u) continue;
        uvec2 mask = uvec2(texelFetch(volume, record + ivec2(slot, 0), 0).gb * 255.0 + 0.5);
        if ((mask.x & 192u) != 0u || mask.y != 0u) return true;
    }
    return false;
}
#endif
