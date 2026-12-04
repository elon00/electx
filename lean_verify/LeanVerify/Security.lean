import LeanVerify.Invariants
namespace LeanVerify
theorem electx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : electxMint st amt val = none := by
  simp [electxMint, hLock]

theorem electx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * electxUnitCostWei) : electxMint st amt val = none := by
  unfold electxMint
  simp [Nat.not_le_of_lt hUnder]

theorem electx_zero_owner_rejected (st : ContractState) :
    electxAcceptOwner st 0 = none := by
  simp [electxAcceptOwner]
end LeanVerify
