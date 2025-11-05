// You can just run: build/tools/simlir-opt/similr-opt %s

func.func @test(%a: i32, %b: i32) -> i32 {
  %c = tawa.add %a, %b : i32
  return %c : i32
}
