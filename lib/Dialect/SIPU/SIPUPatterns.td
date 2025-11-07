#ifndef LIB_DIALECT_SIPU_SIPUPATTERNS_TD_
#define LIB_DIALECT_SIPU_SIPUPATTERNS_TD_

include "SIPUOps.td"
include "mlir/Dialect/Complex/IR/ComplexOps.td"
include "mlir/IR/PatternBase.td"

def LiftConjThroughEval : Pat<
  (SIPU_EvalOp $f, (ConjOp $z, $fastmath)),
  (ConjOp (SIPU_EvalOp $f, $z), $fastmath)
>;

def HasOneUse: Constraint<CPred<"$_self.hasOneUse()">, "has one use">;

// Rewrites (x^2 - y^2) as (x+y)(x-y) if x^2 and y^2 have no other uses.
def DifferenceOfSquares : Pattern<
  (SIPU_SubOp (SIPU_MulOp:$lhs $x, $x), (SIPU_MulOp:$rhs $y, $y)),
  [
    (SIPU_AddOp:$sum $x, $y),
    (SIPU_SubOp:$diff $x, $y),
    (SIPU_MulOp:$res $sum, $diff),
  ],
  [(HasOneUse:$lhs), (HasOneUse:$rhs)]
>;

#endif  // LIB_DIALECT_SIPU_SIPUPATTERNS_TD_
