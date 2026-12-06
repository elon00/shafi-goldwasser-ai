import LeanVerify.Transitions
namespace LeanVerify
def shafi_goldwasser_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shafi_goldwasser_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
