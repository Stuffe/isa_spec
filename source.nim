var shared_source* {.threadvar.}: string

type SourceSlice* = object
  start*: int32
  finish*: int32

proc len*(s: SourceSlice): int32 =
  return s.finish - s.start

proc `$`*(s: SourceSlice): string =
  return shared_source[s.start ..< s.finish]

proc `==`*(a: SourceSlice, b: SourceSlice): bool =
  if a.start == b.start and a.finish == b.finish:
    return true
  if a.len != b.len:
    return false
  for i in a.start ..< a.finish:
    if shared_source[i] != shared_source[b.start - a.start + i]:
      return false
  return true

proc `==`*(a: SourceSlice, b: string): bool =
  if a.len != b.len:
    return false
  for i in a.start ..< a.finish:
    if shared_source[i] != b[i - a.start]:
      return false
  return true

proc `==`*(a: string, b: SourceSlice): bool =
  return b == a
