import LeanVerify.Correctness
namespace LeanVerify
def hilbert_infinite_spaceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hilbert_infinite_spaceMint hilbert_infinite_spaceInit 2 (2 * hilbert_infinite_spaceUnitCostWei)).isSome = true := by decide
example : hilbert_infinite_spaceMint { hilbert_infinite_spaceInit with locked := 2 } 1 hilbert_infinite_spaceUnitCostWei = none := by decide
example : hilbert_infinite_spaceAcceptOwner hilbert_infinite_spaceInit 0 = none := by decide
end LeanVerify
