import LeanVerify.Transitions
namespace LeanVerify
def nexusseqSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nexusseqMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
