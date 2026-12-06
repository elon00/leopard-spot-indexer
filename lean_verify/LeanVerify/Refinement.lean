import LeanVerify.Correctness
namespace LeanVerify
def leopard_spot_indexerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (leopard_spot_indexerMint leopard_spot_indexerInit 2 (2 * leopard_spot_indexerUnitCostWei)).isSome = true := by decide
example : leopard_spot_indexerMint { leopard_spot_indexerInit with locked := 2 } 1 leopard_spot_indexerUnitCostWei = none := by decide
example : leopard_spot_indexerAcceptOwner leopard_spot_indexerInit 0 = none := by decide
end LeanVerify
