import LeanVerify.Transitions
namespace LeanVerify
def leopard_spot_indexerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= leopard_spot_indexerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
