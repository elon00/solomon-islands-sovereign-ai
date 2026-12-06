import LeanVerify.Correctness
namespace LeanVerify
def solomon_islands_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (solomon_islands_sovereign_aiExecute solomon_islands_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : solomon_islands_sovereign_aiExecute solomon_islands_sovereign_aiInitNode 101 5 false = none := by decide
example : solomon_islands_sovereign_aiExecute { solomon_islands_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
