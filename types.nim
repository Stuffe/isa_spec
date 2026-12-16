import std/[algorithm, deques, options, sets, tables]

import expressions, parse, translations

#!fmt: off
type FieldKind* {.pure.} = enum
  fk_var_0, fk_var_1, fk_var_2, fk_var_3, fk_var_4, fk_var_5, fk_var_6, fk_var_7, fk_var_8, fk_var_9, fk_var_10, fk_var_11, fk_var_12, fk_var_13, fk_var_14, fk_var_15, fk_var_16, fk_var_17, fk_var_18, fk_var_19, fk_var_20, fk_var_21, fk_var_22, fk_var_23, fk_var_24, fk_var_25, fk_var_26, fk_var_27, fk_var_28, fk_var_29, fk_var_30, fk_var_31, fk_var_32, fk_var_33, fk_var_34, fk_var_35, fk_var_36, fk_var_37, fk_var_38, fk_var_39, fk_var_40, fk_var_41, fk_var_42, fk_var_43, fk_var_44, fk_var_45, fk_var_46, fk_var_47, fk_var_48, fk_var_49, fk_var_50, fk_var_51, fk_var_52, fk_var_53, fk_var_54, fk_var_55, fk_var_56, fk_var_57, fk_var_58, fk_var_59, fk_var_60, fk_var_61, fk_var_62, fk_var_63, fk_var_64, fk_var_65, fk_var_66, fk_var_67, fk_var_68, fk_var_69, fk_var_70, fk_var_71, fk_var_72, fk_var_73, fk_var_74, fk_var_75, fk_var_76, fk_var_77, fk_var_78, fk_var_79, fk_var_80, fk_var_81, fk_var_82, fk_var_83, fk_var_84, fk_var_85, fk_var_86, fk_var_87, fk_var_88, fk_var_89, fk_var_90, fk_var_91, fk_var_92, fk_var_93, fk_var_94, fk_var_95, fk_var_96, fk_var_97, fk_var_98, fk_var_99, fk_var_100, fk_var_101, fk_var_102, fk_var_103, fk_var_104, fk_var_105, fk_var_106, fk_var_107, fk_var_108, fk_var_109, fk_var_110, fk_var_111, fk_var_112, fk_var_113, fk_var_114, fk_var_115, fk_var_116, fk_var_117, fk_var_118, fk_var_119, fk_var_120, fk_var_121, fk_var_122, fk_var_123, fk_var_124, fk_var_125,
  fk_label
  fk_imm_0,
  fk_uimm_1, fk_uimm_2, fk_uimm_3, fk_uimm_4, fk_uimm_5, fk_uimm_6, fk_uimm_7, fk_uimm_8, fk_uimm_9, fk_uimm_10, fk_uimm_11, fk_uimm_12, fk_uimm_13, fk_uimm_14, fk_uimm_15, fk_uimm_16, fk_uimm_17, fk_uimm_18, fk_uimm_19, fk_uimm_20, fk_uimm_21, fk_uimm_22, fk_uimm_23, fk_uimm_24, fk_uimm_25, fk_uimm_26, fk_uimm_27, fk_uimm_28, fk_uimm_29, fk_uimm_30, fk_uimm_31, fk_uimm_32, fk_uimm_33, fk_uimm_34, fk_uimm_35, fk_uimm_36, fk_uimm_37, fk_uimm_38, fk_uimm_39, fk_uimm_40, fk_uimm_41, fk_uimm_42, fk_uimm_43, fk_uimm_44, fk_uimm_45, fk_uimm_46, fk_uimm_47, fk_uimm_48, fk_uimm_49, fk_uimm_50, fk_uimm_51, fk_uimm_52, fk_uimm_53, fk_uimm_54, fk_uimm_55, fk_uimm_56, fk_uimm_57, fk_uimm_58, fk_uimm_59, fk_uimm_60, fk_uimm_61, fk_uimm_62, fk_uimm_63, fk_uimm_64,
  fk_simm_1, fk_simm_2, fk_simm_3, fk_simm_4, fk_simm_5, fk_simm_6, fk_simm_7, fk_simm_8, fk_simm_9, fk_simm_10, fk_simm_11, fk_simm_12, fk_simm_13, fk_simm_14, fk_simm_15, fk_simm_16, fk_simm_17, fk_simm_18, fk_simm_19, fk_simm_20, fk_simm_21, fk_simm_22, fk_simm_23, fk_simm_24, fk_simm_25, fk_simm_26, fk_simm_27, fk_simm_28, fk_simm_29, fk_simm_30, fk_simm_31, fk_simm_32, fk_simm_33, fk_simm_34, fk_simm_35, fk_simm_36, fk_simm_37, fk_simm_38, fk_simm_39, fk_simm_40, fk_simm_41, fk_simm_42, fk_simm_43, fk_simm_44, fk_simm_45, fk_simm_46, fk_simm_47, fk_simm_48, fk_simm_49, fk_simm_50, fk_simm_51, fk_simm_52, fk_simm_53, fk_simm_54, fk_simm_55, fk_simm_56, fk_simm_57, fk_simm_58, fk_simm_59, fk_simm_60, fk_simm_61, fk_simm_62, fk_simm_63, fk_simm_64,

#!fmt: on
static:
  assert sizeof(FieldKind) == sizeof(uint8)

func is_variable*(input: FieldKind): bool =
  static:
    assert fk_label == fk_var_125.succ()
  input in {fk_var_0 .. fk_var_125}

func is_extendable_to*(a: FieldKind, b: FieldKind): bool =
  if a == fk_imm_0:
    b in {fk_imm_0 .. fk_simm_64}
  elif a in {fk_uimm_1 .. fk_uimm_63}:
    static:
      assert fk_uimm_1.succ(65) == fk_simm_2
      assert fk_uimm_2.succ(65) == fk_simm_3
      assert fk_uimm_63.succ(65) == fk_simm_64
    b in {a .. fk_uimm_64} or b in {a.succ(65) .. fk_simm_64}
  elif a in {fk_simm_1 .. fk_simm_64}:
    b in {a .. fk_simm_64}
  elif a == fk_uimm_64:
    b == fk_uimm_64
  else:
    false

func `$`*(field: FieldKind): string =
  case field
  of fk_label:
    translate((31337_17885987456433, "label")) ## Assembly label
  of fk_imm_0 .. fk_uimm_64:
    translate(
      (31337_74639900282369, "unsigned {n}-bit immediate"),
      ("n", field.ord - fk_imm_0.ord),
    ) ## Assembly immediate
  of fk_simm_1 .. fk_simm_64:
    translate(
      (31337_18299156828551, "signed {n}-bit immediate"),
      ("n", field.ord - fk_simm_1.ord + 1),
    ) ## Assembly immediate
  of fk_var_0 .. fk_var_125:
    translate(
      (31337_12246885387560, "variable {name}"), ("name", field.ord - fk_var_0.ord)
    ) ## Assembly variable

func to_immediate_field_kind*(size: uint8, is_signed: bool): FieldKind =
  assert size <= 64
  FieldKind(0x80 or is_signed.uint8 shl 6 or (size - 1))

func get_tighest_uimm*(num: uint64): FieldKind =
  if num == 0:
    fk_imm_0
  else:
    FieldKind(log2(num).uint8 or 0x80)

func get_tighest_simm*(num: uint64): FieldKind =
  if num == uint64.high:
    fk_simm_1
  else:
    FieldKind((log2(0 - num - 1).uint8 + 1) or 0xC0)

func in_range*(num: uint64, field: FieldKind, to_extend_sign: bool = false): bool =
  case field
  of fk_imm_0 .. fk_uimm_64:
    num shr (field.ord - fk_uimm_1.ord) <= 1
  of fk_simm_1 .. fk_simm_64:
    if to_extend_sign:
      num shr (field.ord - fk_simm_1.ord) <= 1
    else:
      let t = cast[int64](num) shr (field.ord - 0xC0)
      t == 0 or t == -1
  else:
    false

func to_string*(num: uint64, field: FieldKind, to_extend_sign: bool = false): string =
  case field
  of fk_imm_0 .. fk_uimm_64:
    $num
  of fk_simm_1 .. fk_simm_64:
    if to_extend_sign:
      let shift = 63 - (field.ord - fk_simm_1.ord)
      $(cast[int64](num shl shift) shr shift)
    else:
      $cast[int64](num)
  else:
    ""

static:
  assert to_immediate_field_kind(1, false) == fk_uimm_1
  assert to_immediate_field_kind(1, true) == fk_simm_1
  assert to_immediate_field_kind(64, false) == fk_uimm_64
  assert to_immediate_field_kind(64, true) == fk_simm_64
  assert to_immediate_field_kind(37, true) == fk_simm_37
  assert to_immediate_field_kind(37, false) == fk_uimm_37
  assert to_immediate_field_kind(52, false) == fk_uimm_52
  assert to_immediate_field_kind(5, true) == fk_simm_5

  assert get_tighest_uimm(0) == fk_imm_0
  assert get_tighest_uimm(1) == fk_uimm_1
  assert get_tighest_uimm(2) == fk_uimm_2
  assert get_tighest_uimm(0x100) == fk_uimm_9
  assert get_tighest_uimm(0xFFFF) == fk_uimm_16

  assert get_tighest_simm(cast[uint64](-1)) == fk_simm_1
  assert get_tighest_simm(cast[uint64](-2)) == fk_simm_2
  assert get_tighest_simm(cast[uint64](-3)) == fk_simm_3
  assert get_tighest_simm(cast[uint64](-4)) == fk_simm_3
  assert get_tighest_simm(cast[uint64](-5)) == fk_simm_4
  assert get_tighest_simm(cast[uint64](-6)) == fk_simm_4
  assert get_tighest_simm(cast[uint64](-7)) == fk_simm_4
  assert get_tighest_simm(cast[uint64](-8)) == fk_simm_4
  assert get_tighest_simm(cast[uint64](-9)) == fk_simm_5
  assert get_tighest_simm(cast[uint64](-16)) == fk_simm_5
  assert get_tighest_simm(cast[uint64](-17)) == fk_simm_6
  assert get_tighest_simm(cast[uint64](-128)) == fk_simm_8
  assert get_tighest_simm(cast[uint64](-129)) == fk_simm_9

  assert 0.in_range(fk_imm_0)
  assert 0.in_range(fk_uimm_3)
  assert 0.in_range(fk_uimm_64)
  assert 1.in_range(fk_uimm_1)
  assert 1.in_range(fk_uimm_45)
  assert 1.in_range(fk_uimm_64)
  assert 3.in_range(fk_uimm_2)
  assert 3.in_range(fk_uimm_62)
  assert not uint64.high.in_range(fk_uimm_63)
  assert uint64.high.in_range(fk_uimm_64)
  assert uint64.high.in_range(fk_simm_1)
  assert uint64.high.in_range(fk_simm_2)
  assert uint64.high.in_range(fk_simm_64)
  assert 0.in_range(fk_simm_1)
  assert 0.in_range(fk_simm_64)
  assert not (cast[uint64](-2)).in_range(fk_simm_1)
  assert (cast[uint64](-2)).in_range(fk_simm_2)
  assert (cast[uint64](-3)).in_range(fk_simm_3)
  assert (cast[uint64](-4)).in_range(fk_simm_3)
  assert (cast[uint64](-128)).in_range(fk_simm_16)
  assert 1.in_range(fk_simm_1, true)
  assert 3.in_range(fk_simm_2, true)
  assert not 4.in_range(fk_simm_2, true)

type FieldValue* = object
  name*: string
  value*: uint64

type FieldType* = object
  name*: string
  values*: seq[FieldValue]
  bit_length*: uint8

type OperandTypeKind* = enum
  otk_normal
  otk_virtual
  otk_pattern

type OperandTypePattern* = object
  index*: uint8
  str_args*: seq[string]
  field_args*: seq[FieldKind]

type OperandTypeVirtual* = object
  variable_name*: string

  expr*: ExpRef

type OperandType* = object
  variable_name*: string

  case kind*: OperandTypeKind
  of otk_normal:
    options*: seq[FieldKind]
  of otk_virtual:
    expr*: ExpRef
  of otk_pattern:
    patterns*: seq[OperandTypePattern]

#!fmt: off
type BitFieldKind* {.pure.} = enum
  bfk_var_0, bfk_var_1, bfk_var_2, bfk_var_3, bfk_var_4, bfk_var_5, bfk_var_6, bfk_var_7, bfk_var_8, bfk_var_9, bfk_var_10, bfk_var_11, bfk_var_12, bfk_var_13, bfk_var_14, bfk_var_15, bfk_var_16, bfk_var_17, bfk_var_18, bfk_var_19, bfk_var_20, bfk_var_21, bfk_var_22, bfk_var_23, bfk_var_24, bfk_var_25, bfk_var_26, bfk_var_27, bfk_var_28, bfk_var_29, bfk_var_30, bfk_var_31, bfk_var_32, bfk_var_33, bfk_var_34, bfk_var_35, bfk_var_36, bfk_var_37, bfk_var_38, bfk_var_39, bfk_var_40, bfk_var_41, bfk_var_42, bfk_var_43, bfk_var_44, bfk_var_45, bfk_var_46, bfk_var_47, bfk_var_48, bfk_var_49, bfk_var_50, bfk_var_51, bfk_var_52, bfk_var_53, bfk_var_54, bfk_var_55, bfk_var_56, bfk_var_57, bfk_var_58, bfk_var_59, bfk_var_60, bfk_var_61, bfk_var_62, bfk_var_63, bfk_var_64, bfk_var_65, bfk_var_66, bfk_var_67, bfk_var_68, bfk_var_69, bfk_var_70, bfk_var_71, bfk_var_72, bfk_var_73, bfk_var_74, bfk_var_75, bfk_var_76, bfk_var_77, bfk_var_78, bfk_var_79, bfk_var_80, bfk_var_81, bfk_var_82, bfk_var_83, bfk_var_84, bfk_var_85, bfk_var_86, bfk_var_87, bfk_var_88, bfk_var_89, bfk_var_90, bfk_var_91, bfk_var_92, bfk_var_93, bfk_var_94, bfk_var_95, bfk_var_96, bfk_var_97, bfk_var_98, bfk_var_99, bfk_var_100, bfk_var_101, bfk_var_102, bfk_var_103, bfk_var_104, bfk_var_105, bfk_var_106, bfk_var_107, bfk_var_108, bfk_var_109, bfk_var_110, bfk_var_111, bfk_var_112, bfk_var_113, bfk_var_114, bfk_var_115, bfk_var_116, bfk_var_117, bfk_var_118, bfk_var_119, bfk_var_120, bfk_var_121, bfk_var_122, bfk_var_123, bfk_var_124, bfk_var_125, bfk_var_126, bfk_var_127, bfk_var_128, bfk_var_129, bfk_var_130, bfk_var_131, bfk_var_132, bfk_var_133, bfk_var_134, bfk_var_135, bfk_var_136, bfk_var_137, bfk_var_138, bfk_var_139, bfk_var_140, bfk_var_141, bfk_var_142, bfk_var_143, bfk_var_144, bfk_var_145, bfk_var_146, bfk_var_147, bfk_var_148, bfk_var_149, bfk_var_150, bfk_var_151, bfk_var_152, bfk_var_153, bfk_var_154, bfk_var_155, bfk_var_156, bfk_var_157, bfk_var_158, bfk_var_159, bfk_var_160, bfk_var_161, bfk_var_162, bfk_var_163, bfk_var_164, bfk_var_165, bfk_var_166, bfk_var_167, bfk_var_168, bfk_var_169, bfk_var_170, bfk_var_171, bfk_var_172, bfk_var_173, bfk_var_174, bfk_var_175, bfk_var_176, bfk_var_177, bfk_var_178, bfk_var_179, bfk_var_180, bfk_var_181, bfk_var_182, bfk_var_183, bfk_var_184, bfk_var_185, bfk_var_186, bfk_var_187, bfk_var_188, bfk_var_189, bfk_var_190, bfk_var_191, bfk_var_192, bfk_var_193, bfk_var_194, bfk_var_195, bfk_var_196, bfk_var_197, bfk_var_198, bfk_var_199, bfk_var_200, bfk_var_201, bfk_var_202, bfk_var_203, bfk_var_204, bfk_var_205, bfk_var_206, bfk_var_207, bfk_var_208, bfk_var_209, bfk_var_210, bfk_var_211, bfk_var_212, bfk_var_213, bfk_var_214, bfk_var_215, bfk_var_216, bfk_var_217, bfk_var_218, bfk_var_219, bfk_var_220, bfk_var_221, bfk_var_222, bfk_var_223, bfk_var_224, bfk_var_225, bfk_var_226, bfk_var_227, bfk_var_228, bfk_var_229, bfk_var_230, bfk_var_231, bfk_var_232, bfk_var_233, bfk_var_234, bfk_var_235, bfk_var_236, bfk_var_237, bfk_var_238, bfk_var_239, bfk_var_240, bfk_var_241, bfk_var_242, bfk_var_243, bfk_var_244, bfk_var_245, bfk_var_246, bfk_var_247, bfk_var_248, bfk_var_249, bfk_var_250, bfk_var_251,
  bfk_zero
  bfk_one
  bfk_wildcard
  bfk_invalid
  
#!fmt: on
static:
  assert sizeof(BitFieldKind) == sizeof(uint8)

func is_variable*(input: BitFieldKind): bool =
  static:
    assert bfk_zero == bfk_var_251.succ()
  return input in {bfk_var_0 .. bfk_var_251}

func to_variable_index*(input: BitFieldKind): uint8 =
  return cast[uint8](input)

func to_bit_field_kind*(input: uint8): BitFieldKind =
  return BitFieldKind(input)

type Bitfield* = object
  id*: BitFieldKind
  top*: uint32
  bottom*: uint32
  is_direct*: bool

type LexerTokenKind* {.pure, size: uint64.sizeof.} = enum
  ltk_none
  ltk_identifier
  ltk_number
  ltk_separator
  ltk_string

type LexerToken* = object
  kind*: LexerTokenKind
  text*: SourceSlice
  num_value*: uint64

type SyntaxKind* {.pure, size: uint8.sizeof.} = enum
  sk_fixed_identifier
  sk_fixed_number
  sk_fixed_string
  sk_fixed_separator
  sk_field
  sk_pattern

type Syntax* = object
  text*: string
  case kind*: SyntaxKind
  of sk_field, sk_pattern:
    index*: int
  else:
    discard

type Assertion* = object
  exp*: ExpRef
  msg*: string

type InstructionBranch* = object
  cond*: ExpRef
  bit_pattern*: string

type InstructionUnbranched* = object
  syntax*: seq[Syntax]
  operands*: seq[OperandType]
  asserts*: seq[Assertion]
  chunks*: seq[InstructionBranch]
  description*: string

type InstructionDebranched* = object
  syntax*: seq[Syntax]
  operands*: seq[OperandType]
  asserts*: seq[Assertion]
  bit_pattern*: string
  description*: string

type InstructionPattern* = object
  syntax*: seq[Syntax]
  operands*: seq[OperandType]
  asserts*: seq[Assertion]
  string_interpolations*: seq[tuple[texts: seq[string], parameters: seq[int]]]
  field_extensions*:
    seq[tuple[parameter: int, operand: int, option: int, option_parameter: int]]

func name*(i: InstructionUnbranched | InstructionDebranched): string =
  for part in i.syntax:
    if part.kind == sk_fixed_identifier:
      return part.text

func operands*(i: InstructionUnbranched): seq[OperandType] {.error.}

func operand_names*(i: InstructionUnbranched | InstructionDebranched): seq[string] =
  for f in i.operands:
    result.add(f.variable_name)

func syntax_operand_names*(i: InstructionDebranched): seq[string] =
  for f in i.operands:
    if f.kind == otk_normal:
      result.add(f.variable_name)

func has_pc_rel_virtual*(inst: InstructionUnbranched): bool =
  for op in inst.operands:
    if op.kind != otk_virtual:
      continue
    if op.expr.is_pc_rel():
      return true
  false

iterator debranch*(inst: InstructionUnbranched): InstructionDebranched =
  let has_pc_rel = inst.has_pc_rel_virtual()
  var asserts = inst.asserts
  for chunk in inst.chunks:
    asserts.add(Assertion(exp: chunk.cond))

    yield InstructionDebranched(
      syntax: inst.syntax,
      operands: inst.operands,
      asserts: asserts,
      bit_pattern: chunk.bit_pattern,
      description: inst.description,
    )

    if has_pc_rel:
      asserts.set_len(asserts.len - 1)
    else:
      asserts[^1] = Assertion(exp: exp_op(exp_op_not_boolean, [chunk.cond]))

func debranch_to_widest_branch*(inst: InstructionUnbranched): InstructionDebranched =
  var asserts = inst.asserts
  for idx in 0 ..< inst.chunks.high:
    let chunk = inst.chunks[idx]
    asserts.add(Assertion(exp: exp_op(exp_op_not_boolean, [chunk.cond])))
  asserts.add(Assertion(exp: inst.chunks[^1].cond))

  return InstructionDebranched(
    syntax: inst.syntax,
    operands: inst.operands,
    asserts: asserts,
    bit_pattern: inst.chunks[^1].bit_pattern,
    description: inst.description,
  )

func debranch_to_last_branch*(inst: InstructionUnbranched): InstructionDebranched =
  var asserts = inst.asserts
  for idx in 0 ..< inst.chunks.high:
    let chunk = inst.chunks[idx]
    asserts.add(Assertion(exp: exp_op(exp_op_not_boolean, [chunk.cond])))
  asserts.add(Assertion(exp: inst.chunks[^1].cond))

  return InstructionDebranched(
    syntax: inst.syntax,
    operands: inst.operands,
    asserts: asserts,
    bit_pattern: inst.chunks[^1].bit_pattern,
    description: inst.description,
  )

type ParametrizedPattern* = object
  inst*: InstructionPattern
  texts*: seq[string]
  parameters*: seq[int]

func resolve*(
    p: ParametrizedPattern, str_args: seq[string], field_args: seq[FieldKind]
): (string, InstructionDebranched) =
  var body: string
  for i in 0 .. p.parameters.high:
    body &= p.texts[i]
    body &= $str_args[p.parameters[i]]

  if p.texts.len > p.parameters.len:
    body &= p.texts[^1]

  var inst = InstructionDebranched(
    syntax: p.inst.syntax, operands: p.inst.operands, asserts: p.inst.asserts
  )
  for ext in p.inst.field_extensions:
    let field = field_args[ext.parameter]
    let idx = ext.operand
    if inst.operands[idx].kind != otk_pattern:
      assert ext.option_parameter == 0

      inst.operands[idx].options[ext.option] = field
      continue

    inst.operands[idx].patterns[ext.option].field_args[ext.option_parameter] = field

  var str_int_idx = 0
  var op_idx = 0
  for syntax in inst.syntax.mitems:
    case syntax.kind
    of sk_fixed_string:
      let p = p.inst.string_interpolations[str_int_idx]
      for i in 0 .. p.parameters.high:
        syntax.text &= p.texts[i]
        syntax.text &= $str_args[p.parameters[i]]

      if p.texts.len > p.parameters.len:
        syntax.text &= p.texts[^1]
      str_int_idx += 1
    of sk_field:
      op_idx += 1
    of sk_pattern:
      for option in inst.operands[op_idx].patterns.mitems:
        for parameter in option.str_args.mitems:
          let p = p.inst.string_interpolations[str_int_idx]
          for i in 0 .. p.parameters.high:
            parameter &= p.texts[i]
            parameter &= $str_args[p.parameters[i]]

          if p.texts.len > p.parameters.len:
            parameter &= p.texts[^1]
          str_int_idx += 1
      op_idx += 1
    else:
      discard

  return (body, inst)

type InstructionDecodingPath* = object
  exprs*: seq[OperandTypeVirtual]
  asserts*: seq[Assertion]
  operands*: seq[tuple[options: seq[FieldKind], exp: uint32]]

type InstructionDecoder* = object
  bits*: seq[Bitfield]
  bit_length*: uint32
  syntax*: seq[Syntax]
  description*: string
  paths*: seq[InstructionDecodingPath]

type Endianness* = enum
  end_big
  end_little

type FileLocation* = object
  file*: string
  line*: int # We might want to expand this to start/end column

type FileLineInformation* = object
  file*: string
  start_byte*: int # inclusive
  end_byte*: int # exclusive
  # It might make sense to use a more compct representation here since
  # some segments will not actually start at line 1 (e.g. portion in a main file after an include)
  l2b*: seq[int] # line_to_byte @[start_line_1, start_line_2, start_line_2]

type CompleteLineInformation* = object
  # Because we use binary search on this list, various invariants have to be held up.
  # Additionally, the techincally non-required property that all bytes are covered
  # should be enforced by the construction methods
  segments: seq[FileLineInformation]

type Error* = object
  loc*: FileLocation
  message*: string

type LineMessage* = object
  line*: int
  message*: string

type IsaSpec* = object
  name*: string
  variant*: string
  line_comments*: seq[string]
  block_comments*: seq[(string, string)]
  endianness*: Endianness
  field_types*: Table[FieldKind, FieldType]
  mnemonics*: HashSet[string]
  field_names*: HashSet[string]
  instructions*: seq[InstructionUnbranched]
  instruction_hashes*: Table[uint64, seq[int]]
  patterns*: seq[ParametrizedPattern]
  instruction_decoders*: Option[seq[InstructionDecoder]]

type SpecParseResult* = object
  error*: LineMessage
  spec*: IsaSpec
  tokens*: seq[Token]
  id_codes*: seq[uint8]
  header_codes*: seq[uint8]

type DefineValue* = object
  public*: bool
  value*: uint64

type AssemblyResult* = object
  machine_code*: seq[uint8]
  line_info*: CompleteLineInformation
  top_file_line_info*: FileLineInformation
  top_file_descriptions*: seq[LineMessage]
  top_file_errors*: seq[LineMessage]
  errors*: seq[Error]
  tokens*: seq[Token]

type BitPattern* = object
  bits*: seq[Bitfield]
  bit_length*: uint32
  # These are both bit endian lists of 64bit words
  # If bit_length is not a multiple of 64, the first word is the partial one
  fixed_pattern*: seq[uint64]
  expressions*: seq[ExpRef]
  operand_types*: seq[OperandType]
  asserts*: seq[Assertion]

type InstructionHash* = uint64

type IntermediateReprKind* {.pure, size: uint8.sizeof.} = enum
  irk_instruction
  irk_label
  irk_constant
  irk_number_literal
  irk_string_literal
  irk_pad_to
  irk_include
  irk_include_end

type ImRepr* = object
  line*: int
  case kind*: IntermediateReprKind
  of irk_number_literal, irk_string_literal:
    bytes*: seq[uint8]
  of irk_instruction:
    inst_tokens*: seq[LexerToken]
  of irk_label:
    label_name*: SourceSlice
    label_public*: bool
  of irk_constant:
    const_name*: SourceSlice
    const_value*: uint64
    const_kind*: FieldKind
    const_public*: bool
  of irk_include:
    include_file*: string
    include_name*: SourceSlice
    include_public*: bool
  of irk_include_end:
    discard
  of irk_pad_to:
    pad_to_target*: uint64

type SourceParseState* = object
  name*: SourceSlice
  s*: StreamSlice
  line*: int
  dir_path*: string
  normal_path*: string
  has_error*: bool
  defines*: Table[string, (FieldKind, DefineValue)]
  labels*: Table[string, DefineValue]
  public*: bool

type ParseContext* = seq[SourceParseState]

type IrIncludeScope* = object
  file*: string
  name*: SourceSlice
  public*: bool
  defines*: Table[string, (FieldKind, DefineValue)]
  labels*: Table[string, DefineValue]

type IrAssemblyContext* = object
  ret*: AssemblyResult
  ir_arr*: seq[ImRepr]
  isa_spec*: IsaSpec
  resolved_patterns*: Table[string, InstructionDebranched]

type SourceAssemblyContext* = object
  ir*: IrAssemblyContext
  base_path*: string
  sources*: ParseContext

func add_line*(
    li: var CompleteLineInformation, file: string, start_byte: int, line: int
) =
  if (
    li.segments.len == 0 or # This is the first segment
    li.segments[^1].file != file or # This is a new file
    line <= li.segments[^1].l2b.len
      # We jumped back inside the file, e.g. because of duplicate includes
  ):
    if li.segments.len > 0:
      assert start_byte >= li.segments[^1].end_byte - 1
        # See end of function for why we subtract 1

      li.segments[^1].end_byte = start_byte
    else:
      assert start_byte == 0, "Output should start at byte 0"

    li.segments.add(FileLineInformation(file: file, start_byte: start_byte))

  assert line > li.segments[^1].l2b.len, "Duplicate line insertion for " & $line
  if li.segments[^1].l2b.len > 0:
    assert li.segments[^1].l2b[^1] <= start_byte, "Invalid start_byte insertion"
  while li.segments[^1].l2b.len + 1 < line:
    li.segments[^1].l2b.add(start_byte)
  li.segments[^1].l2b.add(start_byte)

  # To make sure line_info instances are always usable, we set `end_byte` here.
  # But we don't know how long the last line is, so we add 1. This allows at least
  # finding this last line by passing in the current length of the output
  # However, if it turns out the line is actually empty, we need to be able to set an
  # otherwise incorrect end_byte value, so we subtract back the 1 from the test
  assert start_byte >= li.segments[^1].end_byte - 1
  li.segments[^1].end_byte = start_byte + 1

func done*(li: var CompleteLineInformation, total_length: int): FileLineInformation =
  if li.segments.len != 0:
    li.segments[^1].end_byte = total_length

  result.file = li.segments[0].file
  for segment in li.segments:
    if segment.file == result.file:
      result.end_byte = segment.end_byte

      let old_len = result.l2b.len
      result.l2b.set_len(segment.l2b.len)
      for i in old_len ..< segment.l2b.len:
        result.l2b[i] = segment.l2b[i]

  var last_line = result.l2b[^1]
  for i in countdown(result.l2b.high, 0):
    if result.l2b[i] == -1:
      result.l2b[i] = last_line
    else:
      last_line = result.l2b[i]

  for i in countdown(li.segments.high, 0):
    if li.segments[i].start_byte == li.segments[i].end_byte:
      li.segments.delete(i)

func get_line_from_byte*(li: CompleteLineInformation, target: int): FileLocation =
  let seg_index = lowerBound(li.segments, target) do(
    segment: FileLineInformation, byte_index: int
  ) -> int:
    if byte_index < segment.start_byte:
      return 1 # byte_index is larger
    if segment.end_byte <= byte_index:
      return -1 # byte_index is smaller
    return 0
  if seg_index > li.segments.high or target < li.segments[seg_index].start_byte:
    return FileLocation(line: 0)
  let line = upperBound(li.segments[seg_index].l2b, target)
  return FileLocation(file: li.segments[seg_index].file, line: line)

func get_line_from_byte*(li: FileLineInformation, target: int): int =
  return upperBound(li.l2b, target)

func get_byte_from_line*(
    line_info: CompleteLineInformation, target: FileLocation
): seq[int] =
  if target.line < 1:
    return

  for segment in line_info.segments:
    if segment.file != target.file:
      continue
    if target.line <= segment.l2b.len and segment.l2b[target.line - 1] >= 0:
      result.add(segment.l2b[target.line - 1])

proc lsr*(a: int, b: int): int =
  return cast[int](cast[uint64](a) shr cast[uint64](b))

proc asr*(a: uint64, b: uint64): uint64 =
  return cast[uint64](cast[int64](a) shr cast[int64](b))
