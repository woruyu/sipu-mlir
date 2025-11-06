// RUN: tutorial-opt %s > %t
// RUN FileCheck %s < %t

module {
  func.func @test_op_syntax(%arg0: !poly.poly<10>, %arg1: !poly.poly<10>) -> !poly.poly<10> {
    // CHECK: poly.add
    %0 = poly.add %arg0, %arg1 : !poly.poly<10>

    return %0 : !poly.poly<10>
  }
}
