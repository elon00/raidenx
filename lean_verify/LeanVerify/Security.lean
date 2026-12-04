import LeanVerify.Invariants
namespace LeanVerify
theorem raidenx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : raidenxMint st amt val = none := by
  simp [raidenxMint, hLock]

theorem raidenx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * raidenxUnitCostWei) : raidenxMint st amt val = none := by
  unfold raidenxMint
  simp [Nat.not_le_of_lt hUnder]

theorem raidenx_zero_owner_rejected (st : ContractState) :
    raidenxAcceptOwner st 0 = none := by
  simp [raidenxAcceptOwner]
end LeanVerify
