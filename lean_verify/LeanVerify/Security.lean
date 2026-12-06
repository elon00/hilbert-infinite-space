import LeanVerify.Invariants
namespace LeanVerify
theorem hilbert_infinite_space_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hilbert_infinite_spaceMint st amt val = none := by
  simp [hilbert_infinite_spaceMint, hLock]

theorem hilbert_infinite_space_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hilbert_infinite_spaceUnitCostWei) : hilbert_infinite_spaceMint st amt val = none := by
  unfold hilbert_infinite_spaceMint
  simp [Nat.not_le_of_lt hUnder]

theorem hilbert_infinite_space_zero_owner_rejected (st : ContractState) :
    hilbert_infinite_spaceAcceptOwner st 0 = none := by
  simp [hilbert_infinite_spaceAcceptOwner]
end LeanVerify
