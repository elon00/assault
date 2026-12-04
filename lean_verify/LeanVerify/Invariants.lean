import LeanVerify.Transitions
namespace LeanVerify
def assaultSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assaultMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
