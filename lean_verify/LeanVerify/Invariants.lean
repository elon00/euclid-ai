import LeanVerify.Transitions
namespace LeanVerify
def euclid_aiCurvePrice (supply : Nat) : Nat :=
  euclid_aiInitialPrice + euclid_aiSlope * supply
end LeanVerify
