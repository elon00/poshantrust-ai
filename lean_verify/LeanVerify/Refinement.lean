import LeanVerify.Correctness
namespace LeanVerify
def poshantrust_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (poshantrust_aiExecute poshantrust_aiInitNode 101 5 true).isSome = true := by decide
example : poshantrust_aiExecute poshantrust_aiInitNode 101 5 false = none := by decide
example : poshantrust_aiExecute { poshantrust_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
