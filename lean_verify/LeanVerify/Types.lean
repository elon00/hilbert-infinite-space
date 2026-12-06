-- Grounded in hilbert-infinite-space (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def hilbert_infinite_spaceUnitCostWei : Nat := 100000
def hilbert_infinite_spaceMaxCap : Nat := 10000
def hilbert_infinite_spaceDecimals : Nat := 18
inductive HilbertInfiniteSpaceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
