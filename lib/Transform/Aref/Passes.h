#ifndef LIB_TRANSFORM_Aref_PASSES_H_
#define LIB_TRANSFORM_Aref_PASSES_H_

#include "lib/Transform/Aref/ReduceNoiseOptimizer.h"

namespace mlir {
namespace tutorial {
namespace Aref {

#define GEN_PASS_REGISTRATION
#include "lib/Transform/Aref/Passes.h.inc"

}  // namespace Aref
}  // namespace tutorial
}  // namespace mlir

#endif  // LIB_TRANSFORM_Aref_PASSES_H_
