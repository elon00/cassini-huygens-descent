import LeanVerify.Invariants
namespace LeanVerify
theorem cassini_huygens_descent_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cassini_huygens_descentMint st amt val = none := by
  simp [cassini_huygens_descentMint, hLock]

theorem cassini_huygens_descent_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cassini_huygens_descentUnitCostWei) : cassini_huygens_descentMint st amt val = none := by
  unfold cassini_huygens_descentMint
  simp [Nat.not_le_of_lt hUnder]

theorem cassini_huygens_descent_zero_owner_rejected (st : ContractState) :
    cassini_huygens_descentAcceptOwner st 0 = none := by
  simp [cassini_huygens_descentAcceptOwner]
end LeanVerify
