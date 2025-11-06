#ifndef LIB_DIALECT_TAWA_TAWADIALECT_TD_
#define LIB_DIALECT_TAWA_TAWADIALECT_TD_

include "mlir/IR/OpBase.td"

def TAWA_Dialect : Dialect {
  let name = "TAWA";
  let summary = "A dialect for arithmetic on TAWA i32s";

  let cppNamespace = "::mlir::tutorial::TAWA";

  let useDefaultTypePrinterParser = 1;
}

#endif  // LIB_DIALECT_TAWA_TAWADIALECT_TD_
