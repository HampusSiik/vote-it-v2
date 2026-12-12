module Security.Core.Types where

open import Data.Nat using (ℕ)
open import Data.String using (String)

-- Public identifiers.
record CandidateId : Set where
  constructor candidate
  field
    value : ℕ

record VoterId : Set where
  constructor voter
  field
    value : ℕ

record CredentialId : Set where
  constructor credential
  field
    value : ℕ

record ElectionId : Set where
  constructor election
  field
    value : ℕ
