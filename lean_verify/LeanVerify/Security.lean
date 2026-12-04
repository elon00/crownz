import LeanVerify.Invariants
namespace LeanVerify
theorem crownz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crownzMint st amt val = none := by
  simp [crownzMint, hLock]

theorem crownz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crownzUnitCostWei) : crownzMint st amt val = none := by
  unfold crownzMint
  simp [Nat.not_le_of_lt hUnder]

theorem crownz_zero_owner_rejected (st : ContractState) :
    crownzAcceptOwner st 0 = none := by
  simp [crownzAcceptOwner]
end LeanVerify
