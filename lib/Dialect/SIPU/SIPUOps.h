#ifndef LIB_DIALECT_SIPU_SIPUOPS_H_
#define LIB_DIALECT_SIPU_SIPUOPS_H_

#include "lib/Dialect/SIPU/SIPUDialect.h"
#include "lib/Dialect/SIPU/SIPUTraits.h"
#include "lib/Dialect/SIPU/SIPUTypes.h"
#include "mlir/Interfaces/InferTypeOpInterface.h" // from @llvm-project
#include "mlir/include/mlir/IR/BuiltinOps.h"      // from @llvm-project
#include "mlir/include/mlir/IR/BuiltinTypes.h"    // from @llvm-project
#include "mlir/include/mlir/IR/Dialect.h"         // from @llvm-project

#define GET_OP_CLASSES
#include "lib/Dialect/SIPU/SIPUOps.h.inc"

#endif // LIB_DIALECT_SIPU_SIPUOPS_H_
