#ifndef LIB_DIALECT_TAWA_TAWAOPS_H_
#define LIB_DIALECT_TAWA_TAWAOPS_H_

#include "lib/Dialect/TAWA/TAWADialect.h"
#include "lib/Dialect/TAWA/TAWATypes.h"
#include "mlir/Interfaces/InferTypeOpInterface.h"
#include "mlir/Interfaces/InferIntRangeInterface.h"
#include "mlir/include/mlir/IR/BuiltinOps.h"
#include "mlir/include/mlir/IR/BuiltinTypes.h"
#include "mlir/include/mlir/IR/Dialect.h"

#define GET_OP_CLASSES
#include "lib/Dialect/TAWA/TAWAOps.h.inc"

#endif // LIB_DIALECT_TAWA_TAWAOPS_H_
