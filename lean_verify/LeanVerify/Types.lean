-- Grounded in honeypotx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def honeypotx_runUnitCostWei : Nat := 100000
def honeypotx_runMaxCap : Nat := 10000
def honeypotx_runDecimals : Nat := 18
inductive HoneypotxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
