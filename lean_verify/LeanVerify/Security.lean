import LeanVerify.Invariants
namespace LeanVerify
theorem leopard_spot_indexer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : leopard_spot_indexerMint st amt val = none := by
  simp [leopard_spot_indexerMint, hLock]

theorem leopard_spot_indexer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * leopard_spot_indexerUnitCostWei) : leopard_spot_indexerMint st amt val = none := by
  unfold leopard_spot_indexerMint
  simp [Nat.not_le_of_lt hUnder]

theorem leopard_spot_indexer_zero_owner_rejected (st : ContractState) :
    leopard_spot_indexerAcceptOwner st 0 = none := by
  simp [leopard_spot_indexerAcceptOwner]
end LeanVerify
