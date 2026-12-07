import LeanVerify.State
namespace LeanVerify
def hilbert_infinite_spaceMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * hilbert_infinite_spaceUnitCostWei then none
  else if st.totalSupply + amount > hilbert_infinite_spaceMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def hilbert_infinite_spaceAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
