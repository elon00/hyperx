import LeanVerify.Invariants
namespace LeanVerify
theorem hyperx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hyperxMint st amt val = none := by
  simp [hyperxMint, hLock]

theorem hyperx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hyperxUnitCostWei) : hyperxMint st amt val = none := by
  unfold hyperxMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperx_zero_owner_rejected (st : ContractState) :
    hyperxAcceptOwner st 0 = none := by
  simp [hyperxAcceptOwner]
end LeanVerify
