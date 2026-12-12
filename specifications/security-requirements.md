# Security requirements

These security requirements are based on the threat model described in the [Threat model](#threat-model) section.
They are designed to ensure that the system is secure against potential threats and vulnerabilities.

## Threat model

The voting system is designed to operate in an environment where the hosting server must not be trusted.

We assume that the server is running in a potentially hostile environment and that an attacker may have complete control over the server and its resources.

The attacker may have root-level access to the host, databases, application processes, storage, and network interfaces. The attacker may also modify the server software, API responses, stored data, and communication between the server and its clients.

The system must therefore not rely on the server to preserve ballot secrecy, correctly record votes, or correctly calculate election results.

The primary security objective is to ensure that elections remain verifiable and that manipulation by the hosting server can be detected.

### Attacker capabilities

We assume an attacker controlling the hosting server can:

- Read all data stored on the server, including databases, files, logs, and backups.
- Modify, delete, insert, or replay stored data.
- Modify the server application and its dependencies.
- Modify API responses and other data sent to clients.
- Observe all communication passing through the server.
- Observe metadata such as IP addresses, request timestamps, and request sizes.
- Deny service to individual users or entire elections.
- Present different data or election results to different users.
- Attempt to correlate voter identities with submitted ballots.
- Attempt to manipulate election configuration and counting results.
- Attempt to serve modified client-side code to users.

We also consider attackers who can submit malicious requests, attempt to exploit implementation vulnerabilities, or interfere with the election process.

### Attacker limitations

We assume the attacker cannot:

- Break correctly implemented cryptographic primitives.
- Recover secret cryptographic keys without compromising the devices or processes holding them.
- Modify the software or data stored on a voter's device without exploiting that device or its software supply chain.
- Forge valid cryptographic signatures without obtaining the corresponding private keys.
- Compromise all independent trustees unless explicitly stated otherwise.

These assumptions are necessary to make the security objectives achievable. They do not imply that such attacks are impossible in practice.

## Trusted components and assumptions

Although the hosting server is untrusted, some components and assumptions are necessary for the system to function.

### Voter devices

Voter devices are assumed to run trusted client software.

The client is responsible for:

- Constructing ballots.
- Encrypting votes before transmission.
- Verifying election configuration.
- Verifying that submitted ballots are correctly represented.
- Verifying election results.

The server must not be able to silently replace the client software with a malicious version.
This requires an independent mechanism for distributing and verifying the client software.

### External identity providers

The system relies on external identity providers to authenticate users and provide identity assertions.

No particular identity provider is inherently trusted by the voting system. Instead, identity providers are configured as trusted authorities for specific elections.

#### Identity provider assumptions

We assume that an accepted identity provider:

- Correctly authenticates users according to its declared authentication policy.
- Issues authentic and verifiable identity assertions.
- Protects its signing keys against unauthorized access.
- Provides accurate identity attributes according to its declared assurance level.

The voting system must not assume that a successful authentication automatically makes a user eligible to participate in an election.

#### Identity provider limitations

The voting system must not rely on an identity provider for ballot secrecy, ballot integrity, or election result verification.

#### Identity provider independence

The system must support multiple identity providers through standardized authentication protocols.

The election configuration must explicitly define which identity providers and identity assurance levels are accepted.

The system must avoid depending on provider-specific identity attributes or functionality wherever possible.

#### Identity and eligibility separation

Authentication and election eligibility must be treated as separate processes.

An identity provider establishes the identity of a user, while the election's eligibility policy determines whether that user is entitled to participate.

Eligibility must be established before anonymous voting credentials are issued.

The process of issuing and using anonymous voting credentials must not create a publicly verifiable or server-accessible association between a user's identity and their ballot.

### Cryptographic assumptions

Cryptographic primitives must be implemented correctly and used according to their security specifications.

Where threshold cryptography is used, we assume that fewer than the required threshold of trustees are compromised.

### Trustees

Trustees participate in election initialization and result decryption.

Any one trustee must be able to verify that the election configuration is valid and that the election results are correctly decrypted.

## Security properties

The system must satisfy the following security properties:

- Ballot secrecy: The system must ensure that no one, including the hosting server, can link a submitted ballot to the identity of the voter who cast it.
- Ballot integrity: The system must ensure that submitted ballots cannot be altered without detection.
- Voter eligibility: The system must ensure that only eligible voters can cast ballots.
- Voter uniqueness: The system must ensure that each eligible voter can cast at most one ballot.
- Election result integrity: The system must ensure that election results cannot be tampered with without detection.
- Auditability: The system must provide mechanisms for independent verification of election results and processes.

## Threats

### Ballot secrecy violation

An attacker may attempt to associate encrypted or decrypted ballots with individual voters.

The system must preserve ballot secrecy even when the hosting server has complete access to its stored data.

### Ballot integrity violation

An attacker may attempt to modify, replace, insert, or delete ballots.

The system must provide cryptographic mechanisms that allow voters and independent auditors to detect such manipulation.

### Voter eligibility and uniqueness violation

An attacker may attempt to submit votes on behalf of other voters or submit multiple votes using the same voting credentials.

The system must ensure that only eligible voters can obtain voting credentials and that each credential can be used at most once.

### Election result integrity violation

An attacker may attempt to manipulate election results by modifying the tallying process or the final results.

The result includes the election parameters, and the final outcome.

### Auditability violation

The system must provide mechanisms that allow voters and independent auditors to verify the integrity of the election results.

### Client manipulation

An attacker may attempt to distribute modified client software that reveals voter selections, changes ballots, or misrepresents election results.

Client integrity must be verifiable independently of the hosting server.

### Denial of service

An attacker may prevent voters from accessing the system, submitting ballots, or verifying election results.

The system should minimize the impact of such attacks, but cannot guarantee availability against an attacker with complete control over the hosting infrastructure.

### Metadata correlation

An attacker may attempt to correlate voter identities with ballots using timestamps, IP addresses, request patterns, or other metadata.

The system should minimize the amount of information that can be used for such correlation.

## Out of scope

The following threats are not fully addressed by the initial system design:

- Compromise of voter devices or their operating systems.
- Compromise of identity provider or its underlying infrastructure.
- Coercion of voters or vote buying.
- Physical observation of voters while they cast their ballots.
- Collusion between a sufficient number of trustees.
- Attacks that break the underlying cryptographic assumptions.
- Complete denial of service by the hosting infrastructure.

These threats may be addressed partially through additional mechanisms, but cannot be assumed to be eliminated by the voting system itself.
