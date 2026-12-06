-- Grounded in shafi-goldwasser-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def shafi_goldwasser_aiUnitCostWei : Nat := 1
def shafi_goldwasser_aiMaxCap : Nat := 10000
def shafi_goldwasser_aiDecimals : Nat := 9
inductive ShafiGoldwasserAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
