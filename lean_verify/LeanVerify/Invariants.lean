import LeanVerify.Transitions
namespace LeanVerify
def electxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= electxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
