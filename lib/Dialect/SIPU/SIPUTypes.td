#ifndef LIB_DIALECT_SIPU_SIPUTYPES_TD_
#define LIB_DIALECT_SIPU_SIPUTYPES_TD_

include "SIPUDialect.td"
include "mlir/IR/AttrTypeBase.td"

// A base class for all types in this dialect
class SIPU_Type<string name, string typeMnemonic> : TypeDef<SIPU_Dialect, name> {
  let mnemonic = typeMnemonic;
}

def SIPUnomial : SIPU_Type<"SIPUnomial", "SIPU"> {
  let summary = "A SIPUnomial with u32 coefficients";

  let description = [{
    A type for SIPUnomials with integer coefficients in a single-variable SIPUnomial ring.
  }];

  let parameters = (ins "int":$degreeBound);
  let assemblyFormat = "`<` $degreeBound `>`";
}

#endif  // LIB_DIALECT_SIPU_SIPUTYPES_TD_
