import LeanVerify.Transitions
namespace LeanVerify
def agora_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= agora_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
