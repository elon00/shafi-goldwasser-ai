import LeanVerify.Correctness
namespace LeanVerify
def shafi_goldwasser_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shafi_goldwasser_aiMint shafi_goldwasser_aiInit 2 (2 * shafi_goldwasser_aiUnitCostWei)).isSome = true := by decide
example : shafi_goldwasser_aiMint { shafi_goldwasser_aiInit with locked := 2 } 1 shafi_goldwasser_aiUnitCostWei = none := by decide
example : shafi_goldwasser_aiAcceptOwner shafi_goldwasser_aiInit 0 = none := by decide
end LeanVerify
