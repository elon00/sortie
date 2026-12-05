import LeanVerify.Transitions
namespace LeanVerify
def sortieSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sortieMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
