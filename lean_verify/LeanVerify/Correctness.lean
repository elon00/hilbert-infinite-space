import LeanVerify.Security
namespace LeanVerify
theorem hilbert_infinite_space_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hilbert_infinite_spaceMint st amt val = some st') :
    st'.totalSupply <= hilbert_infinite_spaceMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hilbert_infinite_spaceMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hilbert_infinite_space_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hilbert_infinite_spaceMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hilbert_infinite_spaceMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
