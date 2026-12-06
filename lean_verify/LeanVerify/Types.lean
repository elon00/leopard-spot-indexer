-- Grounded in leopard-spot-indexer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def leopard_spot_indexerUnitCostWei : Nat := 100000
def leopard_spot_indexerMaxCap : Nat := 10000
def leopard_spot_indexerDecimals : Nat := 18
inductive LeopardSpotIndexerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
