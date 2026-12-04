import LeanVerify.Invariants
namespace LeanVerify
theorem millx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : millxMint st amt val = none := by
  simp [millxMint, hLock]

theorem millx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * millxUnitCostWei) : millxMint st amt val = none := by
  unfold millxMint
  simp [Nat.not_le_of_lt hUnder]

theorem millx_zero_owner_rejected (st : ContractState) :
    millxAcceptOwner st 0 = none := by
  simp [millxAcceptOwner]
end LeanVerify
