import LeanVerify.Invariants
namespace LeanVerify
theorem vibex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vibexMint st amt val = none := by
  simp [vibexMint, hLock]

theorem vibex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vibexUnitCostWei) : vibexMint st amt val = none := by
  unfold vibexMint
  simp [Nat.not_le_of_lt hUnder]

theorem vibex_zero_owner_rejected (st : ContractState) :
    vibexAcceptOwner st 0 = none := by
  simp [vibexAcceptOwner]
end LeanVerify
