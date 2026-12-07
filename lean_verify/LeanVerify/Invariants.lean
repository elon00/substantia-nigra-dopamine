import LeanVerify.Transitions
namespace LeanVerify
def substantia_nigra_dopamineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= substantia_nigra_dopamineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
