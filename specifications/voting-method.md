# Voting methods

There are many different voting methods, each with its own advantages, disadvantages, and mathematical properties.

To support different types of elections and allow voting methods to be changed or extended independently, we distinguish between three concepts:

- **Election types:** Describe the desired outcome of an election.
- **Ballot formats:** Describe how voters express their preferences.
- **Voting methods:** Define how submitted ballots are used to determine the election result.

A voting method may support one or more ballot formats and election types.

## Election types

We consider the following election types:

- **Binary elections:** An election with exactly two possible outcomes, such as a yes/no decision.
- **Single-winner elections:** An election where exactly one alternative is selected from a set of alternatives.
- **Multi-winner elections:** An election where multiple alternatives are selected from a set of alternatives.
  The number of winners is determined by the election configuration.

## Ballot formats

The following ballot formats are considered:

- **Binary ballot:** The voter chooses between two options.
- **Single-choice ballot:** The voter selects exactly one alternative.
- **Approval ballot:** The voter selects any number of alternatives they consider acceptable.
- **Ranked ballot:** The voter ranks alternatives according to their preferences. Equal rankings may be permitted.
- **Score ballot:** The voter assigns a score to each alternative according to a predefined scale.

## Voting methods

Voting methods determine how ballots are aggregated to produce an election result.

Each method has different mathematical properties and may be suitable for different election types.

A voting method must document its supported ballot formats, election types, parameters, and relevant fairness properties.

## Binary elections

Binary elections consist of two possible outcomes.

A common voting method is simple majority voting, where the outcome receiving more than half of the valid votes is selected.

Depending on the election rules, other requirements may apply, such as a minimum quorum or a qualified majority.

## Single-winner elections

Single-winner elections select exactly one alternative from a set of alternatives.

Several voting methods can be used, depending on how voters express their preferences.

### Plurality voting

Each voter selects exactly one alternative.

The alternative receiving the most votes wins.

Plurality voting is simple to understand and implement, but it does not account for voters' preferences beyond their first choice.

### Approval voting

Each voter may select any number of alternatives they consider acceptable.

The alternative receiving the most approvals wins.

Approval voting allows voters to express support for multiple alternatives without requiring them to rank their preferences.

### Schulze method

The Schulze method is a Condorcet voting method based on ranked ballots.

Alternatives are compared pairwise using voters' preferences. The method calculates the strongest paths between alternatives and uses these paths to determine a winner.

A Condorcet winner is an alternative that defeats every other alternative in a pairwise comparison. If a Condorcet winner exists, the Schulze method selects it.

The method can produce ties, which must be resolved according to predefined election rules.

## Multi-winner elections

Multi-winner elections select multiple alternatives from a set of alternatives.

The number of winners is determined by the election configuration.

Multi-winner elections are particularly relevant for elections where several positions must be filled, such as committee elections.

Different methods can prioritize different properties, including overall support and proportional representation.

### Approval voting

Voters may approve any number of alternatives.

The alternatives receiving the most approvals are selected until the required number of positions has been filled.

This method is simple but does not necessarily provide proportional representation.

### Proportional Approval Voting (PAV)

Proportional Approval Voting is a multi-winner voting method designed to provide proportional representation.

Voters approve any number of alternatives. The selected set of winners maximizes a proportional approval score.

PAV attempts to ensure that groups of voters receive representation proportional to their size and support.

### Single Transferable Vote (STV)

STV uses ranked ballots to elect multiple alternatives.

Voters rank alternatives according to their preferences. Votes are transferred between alternatives as candidates are elected or eliminated.

STV is designed to provide proportional representation while allowing voters to express preferences between individual candidates.

### Schulze ranking for multiple winners

The Schulze method can also produce a ranking of alternatives.

One possible multi-winner extension is to select the first k alternatives in that ranking, where k is the number of available positions.

However, this approach does not guarantee proportional representation and should be distinguished from dedicated multi-winner voting methods.

## Tie-breaking

Voting methods may produce tied results.

Tie-breaking rules must be defined before an election begins and must be applied consistently.

Possible approaches include:

- A predefined ordering of alternatives.
- A publicly verifiable random selection.
- A separate tie-breaking election.

The chosen procedure must be included in the election configuration and be independently verifiable.

## Fairness properties

Voting methods have different mathematical properties, and no method satisfies every desirable fairness criterion.

Relevant properties include:

- **Anonymity:** The outcome does not depend on the identities of the voters.
- **Neutrality:** The method treats alternatives symmetrically.
- **Monotonicity:** Increasing support for an alternative should not make its outcome worse.
- **Participation:** Voting should not make a voter worse off compared to abstaining, according to the method's defined preference model.
- **Condorcet consistency:** A Condorcet winner is selected whenever one exists.
- **Proportionality:** Groups of voters receive representation proportional to their support.
- **Consistency:** Combining compatible elections or electorates should preserve the outcome under the method's defined consistency conditions.
