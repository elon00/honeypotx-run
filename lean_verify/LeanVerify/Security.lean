import LeanVerify.Invariants
namespace LeanVerify
theorem honeypotx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : honeypotx_runMint st amt val = none := by
  simp [honeypotx_runMint, hLock]

theorem honeypotx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * honeypotx_runUnitCostWei) : honeypotx_runMint st amt val = none := by
  unfold honeypotx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem honeypotx_run_zero_owner_rejected (st : ContractState) :
    honeypotx_runAcceptOwner st 0 = none := by
  simp [honeypotx_runAcceptOwner]
end LeanVerify
