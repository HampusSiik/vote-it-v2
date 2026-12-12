module Security.Core.Election where

open import Data.List using (List)

open import Security.Core.Types

record ElectionConfig : Set where
  field
    id         : ElectionId
    candidates : List CandidateId
    eligible   : List VoterId
