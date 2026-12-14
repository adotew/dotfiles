vec2 cursorCenter(vec4 cursor) {
  return vec2(cursor.x + cursor.z * 0.5, cursor.y - cursor.w * 0.5);
}

float distanceToSegment(vec2 p, vec2 a, vec2 b) {
  vec2 ab = b - a;
  float denom = max(dot(ab, ab), 0.0001);
  float t = clamp(dot(p - a, ab) / denom, 0.0, 1.0);
  return length(p - (a + ab * t));
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  vec2 uv = fragCoord.xy / iResolution.xy;
  vec4 base = texture(iChannel0, uv);

  float movedAt = iTime - iTimeCursorChange;
  vec2 currentCenter = cursorCenter(iCurrentCursor);
  vec2 previousCenter = cursorCenter(iPreviousCursor);

  float activeMove = step(distance(currentCenter, previousCenter), 0.5);
  activeMove = 1.0 - activeMove;

  float moveFade = exp(-movedAt * 6.0) * activeMove;
  float halfWidth = max(min(iCurrentCursor.z, iCurrentCursor.w) * 0.5, 1.5);
  float trailDist = distanceToSegment(fragCoord.xy, previousCenter, currentCenter);
  // hard edge with 1px antialiasing instead of a soft glow falloff
  float trailMask = (1.0 - smoothstep(halfWidth - 1.0, halfWidth, trailDist)) * moveFade;

  fragColor = vec4(mix(base.rgb, iCursorColor.rgb, trailMask), base.a);
}
