import LeanVerify.Invariants
namespace LeanVerify
theorem zenithx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zenithxMint st amt val = none := by
  simp [zenithxMint, hLock]

theorem zenithx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zenithxUnitCostWei) : zenithxMint st amt val = none := by
  unfold zenithxMint
  simp [Nat.not_le_of_lt hUnder]

theorem zenithx_zero_owner_rejected (st : ContractState) :
    zenithxAcceptOwner st 0 = none := by
  simp [zenithxAcceptOwner]
end LeanVerify
