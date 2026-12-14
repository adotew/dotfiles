// Comet: soft, tapered tail in the cursor color that retracts into the cursor.
const float DURATION = 0.4;    // seconds for the tail to retract
const float OPACITY = 1.0;     // peak tail opacity near the head
const float WIDTH = 0.5;      // head radius as a fraction of cell height
const float SOFTNESS = 0.8;    // fraction of the radius that fades out at the edge

vec2 cursorCenter(vec4 cursor) {
  return vec2(cursor.x + cursor.z * 0.5, cursor.y - cursor.w * 0.5);
}

float sdBox(vec2 p, vec2 center, vec2 halfSize) {
  vec2 d = abs(p - center) - halfSize;
  return length(max(d, 0.0)) + min(max(d.x, d.y), 0.0);
}

float easeOutCubic(float x) {
  return 1.0 - pow(1.0 - x, 3.0);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  vec4 base = texture(iChannel0, fragCoord.xy / iResolution.xy);
  fragColor = base;

  vec2 head = cursorCenter(iCurrentCursor);
  vec2 prev = cursorCenter(iPreviousCursor);
  float progress = clamp((iTime - iTimeCursorChange) / DURATION, 0.0, 1.0);
  if (distance(head, prev) < iCurrentCursor.w * 1.5 || progress >= 1.0) return;

  vec2 tail = mix(prev, head, easeOutCubic(progress));
  vec2 axis = head - tail;
  float t = clamp(dot(fragCoord - tail, axis) / max(dot(axis, axis), 0.0001), 0.0, 1.0);
  float d = length(fragCoord - (tail + axis * t));

  // t = 0 at tail, 1 at head: sqrt gives a teardrop taper, solid core with a soft rim
  float radius = max(iCurrentCursor.w * WIDTH * sqrt(t), 0.5);
  float body = 1.0 - smoothstep(radius * (1.0 - SOFTNESS), radius, d);
  float fade = 1.0 - progress;
  float alpha = body * sqrt(t) * fade * OPACITY;

  // keep the cursor cell itself clean so the comet never covers the glyph
  float cell = sdBox(fragCoord, head, iCurrentCursor.zw * 0.5);
  alpha *= smoothstep(0.0, 2.0, cell);

  vec3 color = iCurrentCursorColor.rgb;
  fragColor.rgb = mix(base.rgb, color, clamp(alpha, 0.0, 1.0));
}
