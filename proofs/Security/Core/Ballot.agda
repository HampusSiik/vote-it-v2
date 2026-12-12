module Security.Core.Ballot where

open import Data.List using (List)
open import Data.Nat using (ℕ)

open import Security.Core.Types

-- Placeholder for an encrypted ballot.
-- The representation will later depend on the cryptographic scheme.
postulate
  Ciphertext : Set

record PlaintextBallot : Set where
  field
    ranking : List CandidateId

record EncryptedBallot : Set where
  field
    id         : ℕ
    ciphertext : Ciphertext
