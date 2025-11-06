#ifndef LIB_TRANSFORM_AREF_REDUCENOISEOPTIMIZER_H
#define LIB_TRANSFORM_AREF_REDUCENOISEOPTIMIZER_H
#ifndef LIB_TRANSFORM_Aref_REDUCENOISEOPTIMIZER_H_
#define LIB_TRANSFORM_Aref_REDUCENOISEOPTIMIZER_H_

#include "mlir/Pass/Pass.h"

namespace mlir {
namespace tutorial {
namespace Aref {

#define GEN_PASS_DECL_REDUCENOISEOPTIMIZER
#include "lib/Transform/Aref/Passes.h.inc"

}  // namespace Aref
}  // namespace tutorial
}  // namespace mlir

#endif  // LIB_TRANSFORM_Aref_REDUCENOISEOPTIMIZER_H_


#endif /* LIB_TRANSFORM_AREF_REDUCENOISEOPTIMIZER_H */
