import LeanVerify.Transitions
namespace LeanVerify
def vaultxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vaultxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
