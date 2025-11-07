#ifndef LIB_DIALECT_SIPU_SIPUDIALECT_TD_
#define LIB_DIALECT_SIPU_SIPUDIALECT_TD_

include "mlir/IR/OpBase.td"

def SIPU_Dialect : Dialect {
  let name = "SIPU";
  let summary = "A dialect for SIPUnomial math";
  let description = [{
    The SIPU dialect defines types and operations for single-variable
    SIPUnomials over integers.
  }];

  let cppNamespace = "::mlir::tutorial::SIPU";

  let useDefaultTypePrinterParser = 1;
  let hasConstantMaterializer = 1;
}

#endif  // LIB_DIALECT_SIPU_SIPUDIALECT_TD_
