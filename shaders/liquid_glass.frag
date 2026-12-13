#version 460 core
#include <flutter/runtime_effect.glsl>

precision highp float;

uniform vec2 uSize;
uniform vec2 uOrigin;
uniform vec4 uShape0;
uniform vec4 uShape1;
uniform vec4 uShape2;
uniform vec4 uShape3;
uniform vec4 uRadii;
uniform float uCount;
uniform float uBlend;
uniform float uBevel;
uniform float uRefract;
uniform float uChroma;
uniform float uFrost;
uniform vec4 uTint;
uniform vec2 uLight;
uniform float uSpec;
uniform float uSaturation;
uniform float uScale;
uniform float uBrightness;
uniform float uOpacity;

uniform sampler2D uTexture;

out vec4 fragColor;

float sdRoundBox(vec2 p, vec4 s, float r) {
  vec2 b = s.zw;
  r = min(r, min(b.x, b.y));
  vec2 q = abs(p - s.xy) - b + r;
  return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
}

float smin(float a, float b, float k) {
  if (k <= 0.0) return min(a, b);
  float h = max(k - abs(a - b), 0.0) / k;
  return min(a, b) - h * h * k * 0.25;
}

float scene(vec2 p) {
  float d = sdRoundBox(p, uShape0, uRadii.x);
  if (uCount > 1.5) d = smin(d, sdRoundBox(p, uShape1, uRadii.y), uBlend);
  if (uCount > 2.5) d = smin(d, sdRoundBox(p, uShape2, uRadii.z), uBlend);
  if (uCount > 3.5) d = smin(d, sdRoundBox(p, uShape3, uRadii.w), uBlend);
  return d;
}

vec4 tex(vec2 px) {
  vec2 uv = px / uSize;
  return texture(uTexture, clamp(uv, vec2(0.0), vec2(1.0)));
}

vec3 frosted(vec2 px) {
  if (uFrost < 0.5) return tex(px).rgb;
  vec3 acc = vec3(0.0);
  for (int i = 0; i < 16; i++) {
    float fi = float(i);
    float r = sqrt((fi + 0.5) / 16.0) * uFrost;
    float a = fi * 2.39996323;
    acc += tex(px + vec2(cos(a), sin(a)) * r).rgb;
  }
  return acc / 16.0;
}

vec4 glass(vec2 frag, vec2 p, float d) {
  float e = 2.0 * max(uScale, 1.0);
  vec2 grad = vec2(scene(p + vec2(e, 0.0)) - scene(p - vec2(e, 0.0)),
                   scene(p + vec2(0.0, e)) - scene(p - vec2(0.0, e))) / (2.0 * e);
  float gl = length(grad);
  vec2 n = gl > 1e-4 ? grad / gl : vec2(0.0);
  vec2 nSoft = grad / max(gl, 1.0);
  float inside = max(-d, 0.0);
  float x = clamp(inside / max(uBevel, 1.0), 0.0, 1.0);
  float edge = 1.0 - x;
  float lens = 1.0 - sqrt(max(1.0 - edge * edge, 0.0));
  vec2 off = -nSoft * lens * uRefract;
  vec3 col;
  if (lens > 0.002 && uChroma > 0.0) {
    float c = uChroma * lens;
    col.r = frosted(frag + off * (1.0 + c)).r;
    col.g = frosted(frag + off).g;
    col.b = frosted(frag + off * (1.0 - c)).b;
  } else {
    col = frosted(frag + off);
  }
  float luma = dot(col, vec3(0.2126, 0.7152, 0.0722));
  col = clamp(mix(vec3(luma), col, uSaturation), 0.0, 1.0);
  col = col + uBrightness;
  col = mix(col, uTint.rgb, uTint.a);
  float facing = dot(n, uLight);
  float px1 = max(uScale, 1.0);
  float rim = 1.0 - smoothstep(0.0, 1.4 * px1, inside);
  float rimLight = rim * (0.18 + 0.82 * pow(abs(facing), 1.5));
  float glow = pow(edge, 3.0) * (0.55 * max(facing, 0.0) + 0.25 * max(-facing, 0.0));
  float shade = pow(edge, 2.0) * max(-facing, 0.0) * 0.06;
  col += vec3(rimLight * 0.85 + glow * 0.35) * uSpec;
  col -= shade * uSpec;
  col = clamp(col, 0.0, 1.0);
  float alpha = clamp(0.5 - d, 0.0, 1.0);
  return vec4(col, 1.0) * alpha;
}

void main() {
  vec2 frag = FlutterFragCoord().xy;
  vec2 p = frag - uOrigin;
  float d = scene(p);
  fragColor = d > 1.5 ? vec4(0.0) : glass(frag, p, d) * uOpacity;
}
