import LeanVerify.Invariants
namespace LeanVerify
theorem frater_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fraterMint st amt val = none := by
  simp [fraterMint, hLock]

theorem frater_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fraterUnitCostWei) : fraterMint st amt val = none := by
  unfold fraterMint
  simp [Nat.not_le_of_lt hUnder]

theorem frater_zero_owner_rejected (st : ContractState) :
    fraterAcceptOwner st 0 = none := by
  simp [fraterAcceptOwner]
end LeanVerify
