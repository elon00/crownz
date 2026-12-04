import LeanVerify.Transitions
namespace LeanVerify
def crownzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crownzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
