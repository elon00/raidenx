import LeanVerify.Transitions
namespace LeanVerify
def raidenxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= raidenxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
