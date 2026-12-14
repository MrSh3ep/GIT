#ifndef HPWW_DUST_GLOW
#define HPWW_DUST_GLOW

#define HPWW_DUST_FULLBRIGHT 1
#define HPWW_DUST_EMISSION_GAIN 1.15
#define HPWW_DUST_BLOOM_ENABLED 1
#define HPWW_DUST_BLOOM_STRENGTH 0.07
#define HPWW_DUST_BLOOM_RADIUS 0.55

// Only HPWW's dedicated dust sprites carry this RGB marker.
const vec3 HPWW_DUST_SPRITE_TAG = vec3(23.0, 231.0, 117.0) / 255.0;
// Chroma reserves 0/1 for particles/entities and 2..226 for material normals.
const float HPWW_DUST_GLOW_TAG = 254.0 / 255.0;

bool hpwwIsDustSprite(vec3 color) {
    return all(lessThan(abs(color - HPWW_DUST_SPRITE_TAG), vec3(0.5 / 255.0)));
}

bool hpwwIsDustGlowTag(float alpha) {
    return abs(alpha - HPWW_DUST_GLOW_TAG) < 0.5 / 255.0;
}

bool hpwwIsParticleDepthTag(float alpha) {
    return alpha < 0.5 / 255.0 || hpwwIsDustGlowTag(alpha);
}
#endif
