import LeanVerify.Transitions
namespace LeanVerify
def zenithxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zenithxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
