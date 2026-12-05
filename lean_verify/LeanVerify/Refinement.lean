import LeanVerify.Correctness
namespace LeanVerify
def euclid_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (euclid_aiDisburse euclid_aiInitReserve 7 200).isSome = true := by decide
example : euclid_aiDisburse euclid_aiInitReserve 9 200 = none := by decide
example : euclid_aiDisburse euclid_aiInitReserve 7 600 = none := by decide
end LeanVerify
