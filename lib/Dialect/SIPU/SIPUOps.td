#ifndef LIB_DIALECT_SIPU_SIPUOPS_TD_
#define LIB_DIALECT_SIPU_SIPUOPS_TD_

include "SIPUDialect.td"
include "SIPUTypes.td"
include "mlir/IR/BuiltinAttributes.td"
include "mlir/IR/OpBase.td"
include "mlir/Interfaces/InferTypeOpInterface.td"
include "mlir/Interfaces/SideEffectInterfaces.td"

// Type constraint for SIPU binop arguments: SIPUs, vectors of SIPUs, or
// tensors of SIPUs.
def SIPUOrContainer : TypeOrValueSemanticsContainer<SIPUnomial, "SIPU-or-container">;

// Inject verification that all integer-like arguments are 32-bits
def Has32BitArguments : NativeOpTrait<"Has32BitArguments"> {
  let cppNamespace = "::mlir::tutorial::SIPU";
}

class SIPU_BinOp<string mnemonic> : Op<SIPU_Dialect, mnemonic, [Pure, ElementwiseMappable, SameOperandsAndResultType]> {
  let arguments = (ins SIPUOrContainer:$lhs, SIPUOrContainer:$rhs);
  let results = (outs SIPUOrContainer:$output);
  let assemblyFormat = "$lhs `,` $rhs attr-dict `:` qualified(type($output))";
  let hasFolder = 1;
  let hasCanonicalizer = 1;
}

def SIPU_AddOp : SIPU_BinOp<"add"> {
  let summary = "Addition operation between SIPUnomials.";
}

def SIPU_SubOp : SIPU_BinOp<"sub"> {
  let summary = "Subtraction operation between SIPUnomials.";
}

def SIPU_MulOp : SIPU_BinOp<"mul"> {
  let summary = "Multiplication operation between SIPUnomials.";
}

def SIPU_FromTensorOp : Op<SIPU_Dialect, "from_tensor", [Pure]> {
  let summary = "Creates a SIPUnomial from integer coefficients stored in a tensor.";
  let arguments = (ins TensorOf<[AnyInteger]>:$input);
  let results = (outs SIPUnomial:$output);
  let assemblyFormat = "$input attr-dict `:` type($input) `->` qualified(type($output))";
  let hasFolder = 1;
}

def SIPU_ToTensorOp : Op<SIPU_Dialect, "to_tensor", [Pure]> {
  let summary = "Converts a SIPUnomial to a tensor of its integer coefficients.";
  let arguments = (ins SIPUnomial:$input);
  let results = (outs TensorOf<[AnyInteger]>:$output);
  let assemblyFormat = "$input attr-dict `:` qualified(type($input)) `->` type($output)";
}

def IntOrComplex : AnyTypeOf<[AnyInteger, AnyComplex]>;

def SIPU_EvalOp : Op<SIPU_Dialect, "eval", [AllTypesMatch<["point", "output"]>, Has32BitArguments]> {
  let summary = "Evaluates a SIPUnomial at a given input value.";
  let arguments = (ins SIPUnomial:$SIPUnomial, IntOrComplex:$point);
  let results = (outs IntOrComplex:$output);
  let assemblyFormat = "$SIPUnomial `,` $point attr-dict `:` `(` qualified(type($SIPUnomial)) `,` type($point) `)` `->` type($output)";
  let hasVerifier = 1;
  let hasCanonicalizer = 1;
}

def SIPU_ConstantOp : Op<SIPU_Dialect, "constant", [Pure, ConstantLike]> {
  let summary = "Define a constant SIPUnomial via an attribute.";
  let arguments = (ins AnyIntElementsAttr:$coefficients);
  let results = (outs SIPUnomial:$output);
  let assemblyFormat = "$coefficients attr-dict `:` qualified(type($output))";
  let hasFolder = 1;
}


#endif  // LIB_DIALECT_SIPU_SIPUOPS_TD_
