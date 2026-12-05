import LeanVerify.Transitions
namespace LeanVerify
def bch_covenant_vault_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_covenant_vault_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
