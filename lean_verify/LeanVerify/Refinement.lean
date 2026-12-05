import LeanVerify.Correctness
namespace LeanVerify
def honeypotx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (honeypotx_runMint honeypotx_runInit 2 (2 * honeypotx_runUnitCostWei)).isSome = true := by decide
example : honeypotx_runMint { honeypotx_runInit with locked := 2 } 1 honeypotx_runUnitCostWei = none := by decide
example : honeypotx_runAcceptOwner honeypotx_runInit 0 = none := by decide
end LeanVerify
