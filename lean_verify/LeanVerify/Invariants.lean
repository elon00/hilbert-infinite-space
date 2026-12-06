import LeanVerify.Transitions
namespace LeanVerify
def hilbert_infinite_spaceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hilbert_infinite_spaceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
