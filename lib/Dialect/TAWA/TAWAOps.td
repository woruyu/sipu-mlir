#ifndef LIB_DIALECT_TAWA_TAWAOPS_TD_
#define LIB_DIALECT_TAWA_TAWAOPS_TD_

include "TAWADialect.td"
include "TAWATypes.td"
include "mlir/IR/BuiltinAttributes.td"
include "mlir/IR/CommonTypeConstraints.td"
include "mlir/IR/OpBase.td"
include "mlir/Interfaces/InferIntRangeInterface.td"
include "mlir/Interfaces/InferTypeOpInterface.td"
include "mlir/Interfaces/SideEffectInterfaces.td"

class TAWA_BinOp<string mnemonic> : Op<TAWA_Dialect, mnemonic, [
    Pure,
    SameOperandsAndResultType,
    DeclareOpInterfaceMethods<InferIntRangeInterface, ["inferResultRanges"]>
]> {
  let arguments = (ins TAWA_I32:$lhs, TAWA_I32:$rhs);
  let results = (outs TAWA_I32:$output);
  let assemblyFormat = "$lhs `,` $rhs attr-dict `:` qualified(type($output))";
}

def TAWA_AddOp : TAWA_BinOp<"add"> {
  let summary = "Addition operation between TAWA ints. Adds noise.";
}

def TAWA_SubOp : TAWA_BinOp<"sub"> {
  let summary = "Subtraction operation between TAWA ints. Adds noise.";
}

def TAWA_MulOp : TAWA_BinOp<"mul"> {
  let summary = "Multiplication operation between TAWA ints. Multiplies noise.";
}

def TAWA_EncodeOp : Op<TAWA_Dialect, "encode", [
    Pure, DeclareOpInterfaceMethods<InferIntRangeInterface, ["inferResultRanges"]>]> {
  let summary = "Encodes a TAWA i32 from a small-width integer, injecting 12 bits of noise.";
  let arguments = (ins AnyIntOfWidths<[1, 2, 3, 4, 5]>:$input);
  let results = (outs TAWA_I32:$output);
  let assemblyFormat = "$input attr-dict `:` type($input) `->` qualified(type($output))";
}

def TAWA_DecodeOp : Op<TAWA_Dialect, "decode", [Pure]> {
  let summary = "Decodes a TAWA integer to a regular integer, failing if the noise is too high.";
  let arguments = (ins TAWA_I32:$input);
  let results = (outs AnyIntOfWidths<[1, 2, 3, 4, 5]>:$output);
  let assemblyFormat = "$input attr-dict `:` qualified(type($input)) `->` type($output)";
}

def TAWA_ReduceNoiseOp : Op<TAWA_Dialect, "reduce_noise", [
    Pure, SameOperandsAndResultType,  DeclareOpInterfaceMethods<InferIntRangeInterface, ["inferResultRanges"]>]> {
  let summary = "Reduces the noise in a TAWA integer to a fixed noise level. Expensive!";
  let arguments = (ins TAWA_I32:$input);
  let results = (outs TAWA_I32:$output);
  let assemblyFormat = "$input attr-dict `:` qualified(type($output))";
}

def TAWA_TwaitOp : Op<TAWA_Dialect, "twait", [Pure]> {
  let summary = "A 'time wait' operation that allows for noise reduction in TAWA integers.";
  let arguments = (ins);
  let results = (outs);
  let assemblyFormat = "attr-dict";
}

#endif  // LIB_DIALECT_TAWA_TAWAOPS_TD_
