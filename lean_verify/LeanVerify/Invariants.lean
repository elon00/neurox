import LeanVerify.Transitions
namespace LeanVerify
def neuroxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= neuroxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
