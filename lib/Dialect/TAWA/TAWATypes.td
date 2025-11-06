#ifndef LIB_DIALECT_TAWA_TAWATYPES_TD_
#define LIB_DIALECT_TAWA_TAWATYPES_TD_

include "TAWADialect.td"
include "mlir/IR/AttrTypeBase.td"

class TAWA_Type<string name, string typeMnemonic> : TypeDef<TAWA_Dialect, name> {
  let mnemonic = typeMnemonic;
}

def TAWA_I32 : TAWA_Type<"TAWAI32", "i32"> {
  let summary = "A type for approximate 32-bit integers.";
}

#endif  // LIB_DIALECT_TAWA_TAWATYPES_TD_
