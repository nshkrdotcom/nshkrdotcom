# NSHKR

I build Elixir libraries for developer tools, AI services, and real-time audio, and publish experiments in mechanistic interpretability. [nshkr.com](https://nshkr.com)

## Featured projects

| Repository | Package | Stars | What it does |
|---|---|---:|---|
| [weld](https://github.com/nshkrdotcom/weld) | [Hex](https://hex.pm/packages/weld) | 1 | Build and publish Hex packages from Elixir monorepos. |

## Project tiers

### Tier 1 — Recently maintained

[hold_ledger](https://github.com/nshkrdotcom/hold_ledger) · [blitz](https://github.com/nshkrdotcom/blitz) · [cli_subprocess_core](https://github.com/nshkrdotcom/cli_subprocess_core) · [med_ex](https://github.com/nshkrdotcom/med_ex)
### Tier 2 — Regular projects

[trinity_coordinator](https://github.com/nshkrdotcom/trinity_coordinator) · [claude_agent_sdk](https://github.com/nshkrdotcom/claude_agent_sdk) · [gemini_ex](https://github.com/nshkrdotcom/gemini_ex) · [json_remedy](https://github.com/nshkrdotcom/json_remedy) · [codex_sdk](https://github.com/nshkrdotcom/codex_sdk) · [DSPex](https://github.com/nshkrdotcom/DSPex) · [agent_session_manager](https://github.com/nshkrdotcom/agent_session_manager) · [snakepit](https://github.com/nshkrdotcom/snakepit) · [snakebridge](https://github.com/nshkrdotcom/snakebridge) · [ollixir](https://github.com/nshkrdotcom/ollixir) · [beam_audit](https://github.com/nshkrdotcom/beam_audit) · [inference](https://github.com/nshkrdotcom/inference) · [external_runtime_transport](https://github.com/nshkrdotcom/external_runtime_transport) · [med_fabric](https://github.com/nshkrdotcom/med_fabric)
### Tier 3 — Other projects

[synapse](https://github.com/nshkrdotcom/synapse) · [flowstone](https://github.com/nshkrdotcom/flowstone) · [supertester](https://github.com/nshkrdotcom/supertester) · [foundation](https://github.com/nshkrdotcom/foundation) · [sinter](https://github.com/nshkrdotcom/sinter) · [dexterity](https://github.com/nshkrdotcom/dexterity) · [playwriter](https://github.com/nshkrdotcom/playwriter) · [tinkex](https://github.com/North-Shore-AI/tinkex) · [antigravity_cli_sdk](https://github.com/nshkrdotcom/antigravity_cli_sdk) · [execution_plane](https://github.com/nshkrdotcom/execution_plane) · [notion_sdk](https://github.com/nshkrdotcom/notion_sdk) · [prompt_runner_sdk](https://github.com/nshkrdotcom/prompt_runner_sdk) · [amp_sdk](https://github.com/nshkrdotcom/amp_sdk) · [github_ex](https://github.com/nshkrdotcom/github_ex) · [pristine](https://github.com/nshkrdotcom/pristine) · [typesafe_api_sdk](https://github.com/nshkrdotcom/typesafe_api_sdk) · [vllm](https://github.com/nshkrdotcom/vllm) · [cursor_cli_sdk](https://github.com/nshkrdotcom/cursor_cli_sdk) · [linear_sdk](https://github.com/nshkrdotcom/linear_sdk) · [llama_cpp_sdk](https://github.com/nshkrdotcom/llama_cpp_sdk)

## Research

I publish methods, controls, artifacts, and negative results alongside the code.

- [Geometry of Conditional Truth](https://github.com/nshkrdotcom/gct) tests how language models carry context across changes in representation. Its preregistered evaluation supported one of eight endpoints for Phi and zero for Qwen. [Cross-model report](https://github.com/nshkrdotcom/gct/blob/main/REPORT_CROSS_MODEL.md)
- [Architecture Mechanics](https://github.com/nshkrdotcom/architecture_mechanics), [Attention Lab](https://github.com/nshkrdotcom/attention_lab), and [Superposition Zoo](https://github.com/nshkrdotcom/superposition_zoo) compare sequence-mixing mechanisms with controlled synthetic and small-model experiments.
- [mwb](https://github.com/nshkrdotcom/mwb) and [mil](https://github.com/nshkrdotcom/mil) are research workbenches. [Research archive](https://github.com/nshkrdotcom/learning)

## Experimental

<details>
<summary>Governed execution architecture and project guide</summary>

## Systems Engineering: Governed AI Execution

The systems portfolio is NSHKR's BEAM-native execution stack: Elixir and OTP services with explicit ownership boundaries. The research and systems programs are distinct, but share one operating principle: important claims should resolve to inspectable evidence.

**[nshkr](https://github.com/nshkrdotcom/nshkr) is the experimental composition workspace:** the composition and release workspace that assembles the owner services into reproducible monolith and distributed deployments. Its `Nshkr.Runtime` application starts those services, binds their dependencies, and decides how the assembled system boots and runs as one platform.

Enterprise AI is moving from suggestion to action. The first wave helped people draft and search. The next changes records, invokes tools, and coordinates durable workflows.

NSHKR is built for that transition. Its core execution path is:

```text
intent -> authority -> workflow -> effect -> receipt -> evidence -> projection -> review -> replay
```

It is not a chat UI, a single agent runtime, or a generic workflow engine. It is write-path infrastructure: the layer where AI proposals become authorized operations and where each operation produces structured, replayable institutional memory.

While the core application stack manages governed execution inside the active workflow, the physical topology is materialised and managed from the outside by **Chassis**—the spatial plane stack manager designed to install, deploy, health-check, and verify the NSHKR execution environment.

The platform has one hard constraint: an AI runtime may produce language, plans, code, tool calls, and operator suggestions, but it does not get a direct path to mutate the world. Every consequential action crosses typed context, authority compilation, durable workflow state, lower-runtime dispatch, receipts, evidence, and replayable proof.

---

## The Systems Problem

Enterprise software usually captures outcomes, not decisions.

A discount field records the number, not why the discount was justified. A contract system records the accepted clause, not the rejected fallback positions. A support tool records closure, not why one resolution path was chosen over another. The record preserves the end state while discarding the institutional judgment that produced it.

AI makes that gap operationally dangerous. As agents begin proposing and performing actions, the system has to capture the request, its authorization and review, the external effect, and the resulting evidence.

Without that substrate, enterprises get automation without institutional memory.

---

## The Core Contract

Every AI-mediated action should be able to answer these questions without reading a prompt transcript:

```text
Who asked for this?
What authority did they have?
What workflow was active?
Which external effect was requested?
What actually happened?
What evidence supports the result?
Who reviewed or overrode it?
Can the entire chain be replayed?
```

In NSHKR, the durable chain is explicit:

```text
Command
  -> OperationContext
  -> ResolvedOperationPlan
  -> AuthorityPacket
  -> GovernedInvocationEnvelope
  -> ExecutionInstruction
  -> EffectReceipt
  -> OperationReceipt
  -> EvidenceRecord
  -> Projection
  -> ReviewCase / Decision
  -> AITrace event DAG
```

That chain is the product surface. Operators, auditors, support teams, and future automation should be able to query how work moved from request to governed action to observed result.

| Question | Platform answer |
|----------|-----------------|
| Who asked? | actor, tenant, installation, request context |
| Why was it allowed? | authority packet, policy refs, capability grants, lease scope |
| What changed? | operation receipt, evidence record, projection row, review decision, lower fact |
| Where did it run? | workflow refs, execution ids, lower receipts, runtime family refs |
| Can it be replayed? | AITrace DAG, causation refs, idempotency keys, release manifests, proof refs |
| Can it be stopped? | operator commands, revocation evidence, workflow signal paths, safe actions |
| Can it cross tenants? | only when row/store tenant, actor scope, lease scope, and substrate tenant agree |

---

## Architecture

The repos form a layered execution stack. Each layer owns one class of truth and has explicit boundaries for what it must not absorb.

```text
Bootstrap & Spatial Control (Beside the Stack)
  -> Chassis

Production Composition & Release
  -> nshkr / Nshkr.Runtime
     -> AppKit
     -> Mezzanine
     -> OuterBrain / Citadel
     -> Jido Integration
     -> Execution Plane
     -> Chassis reconciliation
     -> Synapse / Extravaganza
     -> AITrace / Projections / Reviews / Replay
```

| Layer | Responsibility |
|-------|----------------|
| **nshkr / Nshkr.Runtime** | Production composition root, fail-closed runtime profiles, dependency ordering, release assembly, and monolith/distributed deployment. |
| **Chassis** | Spatial & deployment plane: standalone manager beside the stack that installs, provisions, health-checks, rolls back, and upgrades NSHKR installations. |
| **AppKit** | Product-facing commands, reads, reviews, leases, traces, and stable DTOs. |
| **Mezzanine** | Operational truth: workflows, ledgers, binding registry, receipts, evidence, projections, reviews, and run snapshots. |
| **OuterBrain** | Semantic context, recall, normalized AI outcomes, and semantic failure carriers. |
| **Citadel** | Authority compilation: capabilities, constraints, policy hashes, review gates, downgrade/reject decisions. |
| **Jido Integration** | Connector spine: manifests, operation descriptors, credential leases, governed lower invocation. |
| **Execution Plane** | Raw effect execution across HTTP, CLI, process, sandbox, filesystem, or other lower mechanics. |
| **AITrace** | Causal execution records, replay, redaction, audit lineage, and proof export. |
| **StackLab** | Deterministic proof harness: scanners, acceptance gates, failure drills, and second-product validation. |
| **GroundPlane** | Shared primitive mechanics: refs, idempotency, leases, fences, checkpoints, and persistence helpers. |

The stack is a governed runtime substrate for systems where product commands become durable workflows and replayable, reviewed effects.

---

## How Execution Works

A product does not call a vendor-specific runtime directly. It submits a product-level command through AppKit using product role references such as `:issue_tracker`, `:runtime`, `:evidence`, or `:resource_effect`.

Suppose a product asks to close GitHub issue 42. AppKit accepts the product command. Mezzanine records who requested it, the tenant, the intended effect, and its idempotency context. Citadel decides whether that actor may perform it. Jido Integration resolves the connector, and Execution Plane performs the call. Receipts and evidence return to the workflow, projection, review state, and trace.

The important property is that every step is durable and joinable. Boundary envelopes may denormalize safety fields for local checks, but constructors reject mismatches. That prevents reference drift across workflow, receipt, projection, and replay records.

---

## Boundary Invariants

NSHKR is organized around ownership rather than product features:

- product repos own product behavior and operator journeys
- AppKit owns the public product boundary
- Mezzanine owns reusable operational invariants
- OuterBrain owns semantic context and normalized AI outcomes
- Citadel owns authority and policy compilation
- Jido Integration owns connector manifests, leases, and lower invocation envelopes
- Execution Plane owns raw runtime mechanics and lower receipts
- Chassis owns physical deployment and spatial reality
- AITrace owns replayable proof
- StackLab owns acceptance gates and failure drills

The compact version is:

```text
Products own meaning.
The platform owns operational invariants.
Connectors own vendor mechanics.
Execution owns raw effects.
Chassis owns physical deployment and spatial reality.
Trace infrastructure owns replayable proof.
```

Provider choices are allowed as data in product packs, connector manifests, receipts, traces, fixtures, and documentation. They are not allowed to become reusable platform control flow. The invariant is explicit: no vendor noun below its proper boundary, and no generic platform method that secretly delegates to provider-shaped logic.

---

## Governed Execution Memory

NSHKR's compounding asset is not chat history. It is governed execution memory.

Each run captures the institutional facts that ordinary software drops:

```text
the proposed action
the authority context
the binding and manifest used
the credential scope
the external effect requested
the lower receipt returned
the evidence attached
the human review or override
the projection update
the causal replay path
```

Over time, that becomes an enterprise decision graph grounded in actual work. It can answer:

```text
How did we handle this last time?
Which policy allowed it?
Which exception was approved?
Which connector performed the action?
What evidence supported the decision?
Did the outcome validate the action?
What should be done differently next time?
```

That is the enterprise analogue to the behavioral compounding loops that powered consumer platforms, adapted to enterprise realities: authority, confidentiality, tenant boundaries, credential scope, review, evidence, and auditability.

---

## Provider-Parameterized, Not Provider-Locked

Enterprise AI systems need real tools: code hosts, work trackers, and internal systems. They also need a stable way to add providers that do not exist yet.

A product pack can declare concrete bindings:

```text
issue tracker -> Linear
code host -> GitHub
coding runtime -> Codex
document source -> local deterministic document connector
```

But reusable AppKit and Mezzanine surfaces operate on product roles, operation classes, manifests, receipts, and projections. Provider mechanics live in connector packages or explicit adapter zones.

A system that merely renames `sync_linear_issues` to `sync_source` while still hardcoding Linear underneath has not become generic. NSHKR's scanners and proof gates are designed to catch exactly that failure mode.

---

## Proof-Driven Generality

The stack is not allowed to claim generality based on one product.

`extravaganza` is the first proving-ground product: a coding-operations product that uses provider-specific product semantics while routing governed work through the generic substrate. It preserves product-level concepts such as Linear issues, GitHub pull requests, Codex sessions, workpads, evidence, and cleanup, but those details remain product or connector data rather than platform control flow.

The substrate must also support a neutral second product, `toy_document_review`, through the same path:

```text
source event
  -> work item
  -> runtime/classification
  -> evidence
  -> review
  -> publication
  -> resource effect
  -> receipt
  -> projection
  -> replay
```

If `extravaganza` passes but the neutral product fails, the generic substrate claim is false. StackLab exists to make that visible before the platform decays into glued provider code.

---

## Technical Defensibility

NSHKR's defensibility comes from several compounding technical choices:

- **Durable operation context.** Every governed action joins back to one operation context carrying actor, tenant, installation, trace, request, idempotency, workflow, authority, binding snapshot, and causation references.
- **Binding registry and run snapshots.** Product roles resolve into compiled binding records, connector manifests, credential scopes, and compatibility checks. A run captures the operation plan it will use, so steady-state dispatch does not chase mutable provider configuration on every operation.
- **Authority after resolution.** Citadel authorizes the resolved operation plan after Mezzanine knows the operation class, manifest ref, binding ref, side-effect class, required scope, and credential constraints.
- **Compact receipts plus lineage.** Operation receipts are compact outcome records. Detailed lineage is attached through trace and evidence records, keeping projections efficient while preserving replay depth.
- **Causal replay.** AITrace records execution as a causal DAG with predecessor references. Replay is not raw emission order; concurrent events reduce through deterministic tie-breakers and declared merge semantics.
- **Fail-closed operator semantics.** Missing bindings, stale registry epochs, manifest mismatches, side-effect expansion, scope expansion, missing credential leases, missing confirmation policies, and registry unavailability produce stable, operator-visible failure classes.
- **Static gates and negative controls.** StackLab enforces no-bypass, no-vendor-noun, supervised-process, generic-dispatch, manifest-dependency, Citadel-policy, and legacy-residue gates.

---

## Why BEAM / OTP

Enterprise AI execution is a distributed systems problem before it is a model problem.

NSHKR is naturally aligned with the BEAM model: supervised processes, explicit failure handling, durable state machines, message passing, long-running workflows, and high-concurrency operational systems. The broader ecosystem includes OTP-native components for agent sessions, tracing, connector integration, subprocess-backed AI runtimes, and governed execution.

That is why the stack separates workflow truth, authority, connector mechanics, runtime mechanics, and trace proof instead of hiding them inside one convenient agent process.

---

## Category Position

NSHKR sits between several existing categories but is not reducible to any of them.

| Existing category | Limitation | NSHKR position |
|-------------------|------------|----------------|
| Agent frameworks | Tool execution without durable enterprise governance | Governed execution substrate |
| Workflow engines | Procedural automation without AI-native provenance | AI-mediated workflow truth |
| Observability platforms | Logs and spans after execution | Causal action memory |
| GRC tools | Governance outside the action path | Governance embedded in execution |
| Data warehouses | Read-path analytics after decisions | Write-path capture during decisions |
| SaaS agents | Siloed provider workflows | Cross-system provider-parameterized substrate |

---

## Start Here

| If you care about | Start with | What to look for |
|-------------------|------------|------------------|
| Experimental composition and releases | [nshkr](https://github.com/nshkrdotcom/nshkr) | `Nshkr.Runtime`, owner-ordered services, fail-closed profiles, deployment composition, and release verification |
| Spatial topology & stack management | [chassis](https://github.com/nshkrdotcom/chassis) | Standalone host deployment, topology manifests, node placement, rollback controls, and self-upgrades |
| Product boundary and no-bypass rules | [app_kit](https://github.com/nshkrdotcom/app_kit), [extravaganza](https://github.com/nshkrdotcom/extravaganza) | Stable northbound DTOs, product commands, operator reads, reviews, install bootstrap, product/hazmat scans |
| Durable operational truth | [mezzanine](https://github.com/nshkrdotcom/mezzanine) | Pack compilation, binding registry, workflow lifecycle, execution ledgers, decisions, evidence, projections |
| Semantic and authority separation | [outer_brain](https://github.com/nshkrdotcom/outer_brain), [citadel](https://github.com/nshkrdotcom/citadel) | Context assembly, semantic outcomes, policy compilation, authority packets, governance envelopes |
| Connector spine and lower facts | [jido_integration](https://github.com/agentjido/jido_integration) | Manifests, operation descriptors, leases, auth lifecycle, connector admission, lower-fact reads |
| Raw runtime mechanics | [execution_plane](https://github.com/nshkrdotcom/execution_plane), [cli_subprocess_core](https://github.com/nshkrdotcom/cli_subprocess_core), [agent_session_manager](https://github.com/nshkrdotcom/agent_session_manager) | Process/session/JSON-RPC lanes, sandbox posture, lower receipts, terminal and coding-session mechanics |
| Provider families | [pristine](https://github.com/nshkrdotcom/pristine), [prismatic](https://github.com/nshkrdotcom/prismatic), [github_ex](https://github.com/nshkrdotcom/github_ex), [linear_sdk](https://github.com/nshkrdotcom/linear_sdk), [notion_sdk](https://github.com/nshkrdotcom/notion_sdk) | OpenAPI, GraphQL, REST, and connector-specific normalization without owning platform truth |
| Python and ML runtime bridges | [snakepit](https://github.com/nshkrdotcom/snakepit), [snakebridge](https://github.com/nshkrdotcom/snakebridge), [slither](https://github.com/nshkrdotcom/slither), [DSPex](https://github.com/nshkrdotcom/DSPex) | External runtime pools, generated bindings, Python-backed pipelines, DSPy-style optimization on BEAM surfaces |
| Clinical WebRTC, biosignal capture & medical AI | [med_ex](https://github.com/nshkrdotcom/med_ex), [med_fabric](https://github.com/nshkrdotcom/med_fabric), [medlum](https://github.com/nshkrdotcom/medlum), [medlum_lab](https://github.com/nshkrdotcom/medlum_lab) | Two-path WebRTC Opus preview + lossless 48 kHz PCM capture, transactional FHIR R4 delivery, 5-backend Docling PDF ingestion, and 5-agent clinical hallucination verification |
| Proof and operator visibility | [stack_lab](https://github.com/nshkrdotcom/stack_lab), [AITrace](https://github.com/nshkrdotcom/AITrace), [ElixirScope](https://github.com/nshkrdotcom/ElixirScope), [switchyard](https://github.com/nshkrdotcom/switchyard) | Restart drills, fault injection, trace joins, execution cinema, operator workbench surfaces |

---

## Engineering Principles

- **One owner per durable fact.** Execution records, decision records, lower receipts, source publications, memory fragments, and operator projections each need a clear writer.
- **Semantic richness stops at the boundary.** LLMs can propose, summarize, repair, and classify. Durable mutation requires typed intent, authority, idempotency, and an owner that can replay or reject the operation.
- **Lower runtimes emit receipts, not meaning.** Execution Plane and provider-family packages own transport fidelity, session mechanics, placement, sandbox posture, and raw facts. Product meaning and review state live above them.
- **Read paths still need tenant proof.** A caller-supplied run id, receipt id, issue id, or workflow id is never enough. Tenant scope has to match at the public surface, substrate authorization layer, and lower-facts boundary.
- **Long-lived work is workflow state.** Temporal owns active workflow lifecycle where durable orchestration matters. Postgres owns facts and projections. Local queues are delivery and cleanup tools only where explicitly retained.
- **Proof is a product surface.** Trace ids, causation, idempotency, source positions, schema hashes, release manifests, projection hashes, audit facts, and proof tokens are part of the operator contract.
- **Generate scaffolding, keep meaning explicit.** DTOs, mappers, manifests, and bridge code can be generated when that reduces drift. Policy interpretation, pack semantics, and owner decisions remain explicit source.

</details>

<details>
<summary>Clinical systems notes</summary>

## Clinical & Medical Systems: Real-Time WebRTC Telemetry & Edge Clinical AI

> In clinical software, neither a lossy real-time media stream nor an unverified LLM summary can silently become the medical record. The medical stack applies NSHKR's evidence-first architecture across two planes: **real-time WebRTC clinical media & device encounters** (`med_ex`, `med_fabric`) and **traceable clinical document ingestion & edge medical AI verification** (`medlum`, `medlum_lab`).

| Repository | Plane & Role | Key Technical Guarantees |
|------------|--------------|--------------------------|
| **[med_ex](https://github.com/nshkrdotcom/med_ex)** | **Real-Time Clinical Audio & WebRTC Opus SDK** (`:med_ex`) | 48 kHz mono PCM16LE `AudioWorklet` (voice DSP disabled, sample-clock gap detection, 8-frame credit window), atomic fsynced `<file_sha256>.wav` writer, demand-driven `Membrane.Opus.Encoder` (`libopus` `:audio` mode), and replaceable `ExWebRTC` send-only preview peer with dual packet-sequence / 48 kHz sample-index clocks. |
| **[med_fabric](https://github.com/nshkrdotcom/med_fabric)** | **Connected Remote Examination & HL7 FHIR R4 Platform** | Composes 1:1 browser P2P WebRTC talkback, replaceable `med_ex` diagnostic preview, lossless WAV capture, and fileless vitals (`pulse_rate`) in one authorized encounter. Commits explicit clinician acceptance and export intent in one locked PostgreSQL 18 transaction and delivers via HL7 FHIR R4 conditional create (`If-None-Exist`) with strict semantic read-back. |
| **[medlum](https://github.com/nshkrdotcom/medlum)** | **Traceable Clinical Document Ingestion & Reporting App** | Phoenix LiveView platform with a 5-backend Docling PDF ingestion engine (local CPU/GPU, Docker CPU/GPU, and auto-provisioned/auto-shutdown Vast.ai cloud GPU with live SSE page progress), Gemini structured clinical summaries with `CitationSanitizer` span provenance, shallow-preload LLM telemetry, and 4-tier RBAC. |
| **[medlum_lab](https://github.com/nshkrdotcom/medlum_lab)** | **Edge Medical AI Libraries, 5-Agent CVL & Data Pipelines** | Houses 4 OTP-native Elixir medical NLP packages (`medlum_llm` with 5-agent Clinical Verification Layer consensus, `clinical_ner_ex` hybrid rule/Bumblebee NER, `med_ontology_ex` offline ETS/DETS SNOMED-CT/ICD-10/RxNorm/LOINC lookup, `elixir_bio_clinicalbert`) and 10 synthetic EHR (Synthea/SDV/DoppelGANger) & FHIR/OMOP/MONAI pipelines. |

</details>

## Repository Atlas

| Category | Repositories |
|---|---:|
| [AI Agents](#category-nshkr-ai-agents) | 15 |
| [AI SDKs](#category-nshkr-ai-sdk) | 23 |
| [AI Infrastructure](#category-nshkr-ai-infra) | 38 |
| [Research](#category-nshkr-research) | 13 |
| [Medical & Clinical Systems](#category-nshkr-medical) | 4 |
| [ML & Learning](#category-nshkr-ml) | 2 |
| [Security](#category-nshkr-security) | 4 |
| [Verification](#category-nshkr-verification) | 1 |
| [Schema](#category-nshkr-schema) | 4 |
| [Testing](#category-nshkr-testing) | 4 |
| [Observability](#category-nshkr-observability) | 4 |
| [Developer Tools](#category-nshkr-devtools) | 20 |
| [OTP](#category-nshkr-otp) | 6 |
| [Data](#category-nshkr-data) | 5 |
| [Crucible Stack](#category-nshkr-crucible) | 36 |
| [Ingot Stack](#category-nshkr-ingot) | 4 |
| [User Interface](#category-nshkr-ui) | 1 |
| [Omarchy](#category-nshkr-omarchy) | 3 |
| [Utilities](#category-nshkr-utility) | 4 |
| [AI Research](#category-nshkr-ai-research) | 1 |
| [AI Tools](#category-nshkr-ai-tools) | 1 |
| [Ecosystem](#category-nshkr-ecosystem) | 1 |
| [Misc](#category-nshkr-misc) | 1 |
| [ML Research](#category-nshkr-ml-research) | 1 |
| [Tools](#category-nshkr-tools) | 1 |
| [Other Projects](#category-uncategorized) | 6 |


<a id="repositories-by-category"></a>

<!-- ATLAS START -->
<a id="category-nshkr-ai-agents"></a>

### AI Agents

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/trinity_coordinator](https://github.com/nshkrdotcom/trinity_coordinator) | 79 | Tier 2 | TRINITY in Elixir (An Evolved LLM Coordinator): route LLM calls via a small-model hidden-state router + Axon coordination head, with Thinker/Worker/Verifier orchestration and policy loop for acceptance-driven completion. |
| [nshkrdotcom/synapse](https://github.com/nshkrdotcom/synapse) | 50 | Tier 3 | Headless, declarative multi-agent orchestration framework with a domain-agnostic signal bus, workflow engine with Postgres persistence, and configurable agent runtime (ships code review domain). |
| [nshkrdotcom/flowstone](https://github.com/nshkrdotcom/flowstone) | 32 | Tier 3 | Asset-first data orchestration for Elixir/BEAM. Dagster-inspired with OTP fault tolerance, LiveView dashboard, lineage tracking, checkpoint gates, and distributed execution via Oban. |
| [nshkrdotcom/DSPex](https://github.com/nshkrdotcom/DSPex) | 20 | Tier 2 | Declarative Self Improving Elixir - DSPy Orchestration in Elixir |
| [nshkrdotcom/ds_ex](https://github.com/nshkrdotcom/ds_ex) | 18 | Experimental | DSPEx - Declarative Self-improving Elixir   A BEAM-Native AI Program Optimization Framework |
| [nshkrdotcom/ALTAR](https://github.com/nshkrdotcom/ALTAR) | 8 | Experimental | The Agent & Tool Arbitration Protocol |
| [nshkrdotcom/mabeam](https://github.com/nshkrdotcom/mabeam) | 8 | Experimental | Multi-agent systems framework for the BEAM platform - build distributed autonomous agents with OTP supervision and fault tolerance |
| [nshkrdotcom/pipeline_ex](https://github.com/nshkrdotcom/pipeline_ex) | 8 | Experimental | Claude Code + Gemini AI collaboration orchestration tools |
| [nshkrdotcom/jido_hive](https://github.com/nshkrdotcom/jido_hive) | 2 | Experimental | Phoenix coordination server and embeddable Elixir client for augmented human-AI telepathy. Transforms multiplayer terminal chat into live, room-scoped structured context graphs and actionable consensus workflows. |
| [nshkrdotcom/stack_coder](https://github.com/nshkrdotcom/stack_coder) | 2 | Experimental | An advanced Elixir-based AI coding agent focused on full-stack code generation, orchestration, and intelligent source code management. |
| [nshkrdotcom/flowstone_ai](https://github.com/nshkrdotcom/flowstone_ai) | 1 | Experimental | FlowStone integration for altar_ai - AI-powered data pipeline assets with classify_each, enrich_each, embed_each helpers and unified telemetry |
| [nshkrdotcom/synapse_ai](https://github.com/nshkrdotcom/synapse_ai) | 1 | Experimental | Synapse integration for altar_ai - SDK-backed LLM providers for multi-agent workflows with automatic fallback, signal handlers, and workflow actions |
| [nshkrdotcom/extravaganza](https://github.com/nshkrdotcom/extravaganza) | 0 | Experimental | First proving-ground product app for the nshkr stack: a thin, sophisticated operations surface above AppKit that configures a generalized AI-work business engine, coordinates multi-agent execution across local and remote infrastructure, and turns distributed agent operations into a secure operator product. |
| [nshkrdotcom/menu-nook](https://github.com/nshkrdotcom/menu-nook) | 0 | Experimental | Lightweight native x64 Win32 C17 system tray client, instant control window, and event-driven desktop capture engine (Raw Input + WinEvent + owner-only Named Pipe) with a decoupled Elixir/OTP provider SDK, Phoenix LiveView telemetry dashboard, and loopback HTTP/WebSocket protocol. |
| [nshkrdotcom/mezzanine](https://github.com/nshkrdotcom/mezzanine) | 0 | Experimental | Neutral high-level reusable monorepo for the nshkr stack: Ash-driven business semantics, configurable workflow machinery, operational state models, and reusable application logic above AppKit and below proving-ground products, built to run global AI operations across distributed clusters through pure effects projected to execution_plane. |

<a id="category-nshkr-ai-sdk"></a>

### AI SDKs

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/claude_agent_sdk](https://github.com/nshkrdotcom/claude_agent_sdk) | 38 | Tier 2 | An Elixir SDK for Claude Code - provides programmatic access to Claude Code CLI with streaming message processing |
| [nshkrdotcom/gemini_ex](https://github.com/nshkrdotcom/gemini_ex) | 37 | Tier 2 | Elixir Interface / Adapter for Google Gemini LLM, for both AI Studio and Vertex AI |
| [nshkrdotcom/codex_sdk](https://github.com/nshkrdotcom/codex_sdk) | 28 | Tier 2 | OpenAI Codex SDK written in Elixir |
| [nshkrdotcom/agent_session_manager](https://github.com/nshkrdotcom/agent_session_manager) | 11 | Tier 2 | Agent Session Manager - A comprehensive Elixir library for managing AI agent sessions, state persistence, conversation context, and multi-agent orchestration workflows |
| [nshkrdotcom/ollixir](https://github.com/nshkrdotcom/ollixir) | 5 | Tier 2 | Ollixir provides a first-class Elixir client with feature parity to the official ollama-python library. Ollixir runs large language models locally or on your infrastructure via Ollama. |
| [nshkrdotcom/typesafe_sdk](https://github.com/nshkrdotcom/typesafe_sdk) | 5 | Experimental | An idiomatic, type-safe Elixir port of the official TypeScript AI SDK (ai / ai-sdk) providing unified LLM integrations, streaming text and structured outputs, tool calling, and agentic workflows. Jev is their current flagship model and is the first System One model. |
| [nshkrdotcom/altar_ai](https://github.com/nshkrdotcom/altar_ai) | 4 | Experimental | Protocol-based AI adapter foundation for Elixir - unified abstractions for gemini_ex, claude_agent_sdk, codex_sdk with automatic fallback, capability detection, and telemetry |
| [nshkrdotcom/antigravity_cli_sdk](https://github.com/nshkrdotcom/antigravity_cli_sdk) | 2 | Tier 3 | Elixir SDK for the Google Antigravity CLI (agy) — stream-json headless sessions, governed launch, and stack integration via cli_subprocess_core and agent_session_manager. Standalone execute/run APIs, materialized governed credentials, multi-instance isolation, and Hex-ready docs for nshkrdotcom AI SDK consumers. |
| [nshkrdotcom/jules_ex](https://github.com/nshkrdotcom/jules_ex) | 2 | Experimental | Elixir client SDK for the Jules API - orchestrate AI coding sessions |
| [nshkrdotcom/notion_sdk](https://github.com/nshkrdotcom/notion_sdk) | 2 | Tier 3 | Native Elixir SDK for the Notion API — comprehensive, idiomatic client for Notion workspaces, databases, pages, blocks, users, comments, and search. Built on OTP with supervised HTTP, automatic rate limiting, pagination helpers, and robust error handling for BEAM applications. |
| [nshkrdotcom/amp_sdk](https://github.com/nshkrdotcom/amp_sdk) | 1 | Tier 3 | Elixir SDK for the Amp CLI — provides a comprehensive client library for interacting with Amp's AI-powered coding agent, including thread management, tool orchestration, streaming responses, and programmatic access to Amp's full feature set from Elixir/OTP applications |
| [nshkrdotcom/cli_subprocess_core](https://github.com/nshkrdotcom/cli_subprocess_core) | 1 | Tier 1 | Foundational Elixir runtime library for deterministic CLI subprocess orchestration, normalized event and payload semantics, provider profile contracts, registry plumbing, and shared support modules for the nshkr AI SDK runtime stack rearchitecture. |
| [nshkrdotcom/github_ex](https://github.com/nshkrdotcom/github_ex) | 1 | Tier 3 | Native Elixir SDK for the GitHub REST API — comprehensive, idiomatic client for repositories, issues, pull requests, actions, organizations, users, apps, and more. Built on OTP with supervised HTTP, OAuth and token onboarding, pagination helpers, rate-limit awareness, and robust error handling for BEAM applications. |
| [nshkrdotcom/mcp_client](https://github.com/nshkrdotcom/mcp_client) | 1 | Experimental | Full-featured Elixir client for the Model Context Protocol (MCP) with multi-transport support, resources, prompts, tools, and telemetry. |
| [nshkrdotcom/typesafe_api_sdk](https://github.com/nshkrdotcom/typesafe_api_sdk) | 1 | Tier 3 | Minimal Elixir client and HTTP/wire SDK for TypeSafe System One API, featuring OpenAPI-driven operations, bearer authentication, typed wire structs (Noul, Choice, Score), and normalized retry semantics over Pristine. |
| [nshkrdotcom/vllm](https://github.com/nshkrdotcom/vllm) | 1 | Tier 3 | vLLM - High-throughput, memory-efficient LLM inference engine with PagedAttention, continuous batching, CUDA/HIP optimization, quantization (GPTQ/AWQ/INT4/INT8/FP8), tensor/pipeline parallelism, OpenAI-compatible API, multi-GPU/TPU/Neuron support, prefix caching, and multi-LoRA capabilities |
| [North-Shore-AI/crucible_prompts](https://github.com/North-Shore-AI/crucible_prompts) | 0 | Experimental | Prompt and parsing utilities for Crucible and NSAI. Provides templating, schema validation, structured output parsing, and tool-call helpers for consistent LLM IO. |
| [North-Shore-AI/nsai_llm](https://github.com/North-Shore-AI/nsai_llm) | 0 | Experimental | Shared LLM Actions for NSAI runtimes. Wraps PortfolioCore adapters with Jido.Action semantics and CrucibleIR.Backend input/output to centralize provider access. |
| [nshkrdotcom/cursor_cli_sdk](https://github.com/nshkrdotcom/cursor_cli_sdk) | 0 | Tier 3 | Elixir SDK for the Cursor Agent CLI (agent) — stream-json headless sessions, governed launch, and stack integration via cli_subprocess_core and agent_session_manager. Standalone execute/run APIs, external auth via CURSOR_API_KEY, multi-instance subprocess isolation, and Hex-ready docs for nshkrdotcom AI SDK consumers. |
| [nshkrdotcom/external_runtime_transport](https://github.com/nshkrdotcom/external_runtime_transport) | 0 | Tier 2 | An Elixir-first external runtime transport foundation for AI SDK integrations, focused on clean transport boundaries, provider interoperability, protocol adapters, and production-grade documentation, packaging, and operational ergonomics for downstream nshkrdotcom runtime and SDK ecosystems. |
| [nshkrdotcom/linear_sdk](https://github.com/nshkrdotcom/linear_sdk) | 0 | Tier 3 | Elixir SDK for Linear built on Prismatic, using a schema-driven GraphQL toolchain, thin provider-specific configuration, generated operations and models, and professional docs, verification, and examples for production-grade client use. |
| [nshkrdotcom/llama_cpp_sdk](https://github.com/nshkrdotcom/llama_cpp_sdk) | 0 | Tier 3 | Barebones Elixir wrapper and integration surface for llama.cpp experiments, local inference workflows, and future nshkr AI SDK interoperability, with repository assets, docs, and package metadata prepared for professional distribution. |
| [nshkrdotcom/self_hosted_inference_core](https://github.com/nshkrdotcom/self_hosted_inference_core) | 0 | Experimental | Core Elixir primitives for building reliable self-hosted inference clients, provider adapters, transport boundaries, and operational controls for private AI runtimes across local, edge, and dedicated infrastructure. |

<a id="category-nshkr-ai-infra"></a>

### AI Infrastructure

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/json_remedy](https://github.com/nshkrdotcom/json_remedy) | 32 | Tier 2 | A practical, multi-layered JSON repair library for Elixir that intelligently fixes malformed JSON strings commonly produced by LLMs, legacy systems, and data pipelines. |
| [nshkrdotcom/rag_ex](https://github.com/nshkrdotcom/rag_ex) | 13 | Experimental | Elixir RAG library with multi-LLM routing (Gemini, Claude, OpenAI, Ollama), GraphRAG, knowledge graphs, modular retrievers/rerankers, composable pipelines, pgvector integration, advanced chunking, and tool-using agents. Fork of bitcrowd/rag. |
| [nshkrdotcom/snakepit](https://github.com/nshkrdotcom/snakepit) | 10 | Tier 2 | High-performance, generalized process pooler and session manager for external language integrations. Orchestrates and supervises languages like Python and Javascript from Elixir. |
| [nshkrdotcom/snakebridge](https://github.com/nshkrdotcom/snakebridge) | 9 | Tier 2 | Compile-time Elixir code generator for Python library bindings. Declare dependencies in mix.exs, generate type-safe modules with introspected typespecs and docs. Deterministic git-friendly output, strict CI mode, streaming, and custom helpers. Runtime via Snakepit. |
| [nshkrdotcom/gepa_ex](https://github.com/nshkrdotcom/gepa_ex) | 6 | Experimental | Elixir implementation of GEPA: LLM-driven evolutionary optimization using Pareto-efficient search for text-based systems. Features OpenAI/Gemini integration, BEAM concurrency, OTP supervision, 218 tests with 75% coverage. |
| [North-Shore-AI/tinkex_cookbook](https://github.com/North-Shore-AI/tinkex_cookbook) | 3 | Experimental | Elixir port of tinker-cookbook: training and evaluation recipes for the Tinker ML platform. |
| [nshkrdotcom/command](https://github.com/nshkrdotcom/command) | 3 | Experimental | Core Elixir library for AI agent orchestration - unified workbench for running, tracking, and orchestrating multi-provider LLM agents with sessions, workflows, RAG indexes, tool approvals, and cost tracking |
| [nshkrdotcom/system_one_sdk](https://github.com/nshkrdotcom/system_one_sdk) | 3 | Experimental | Provider-neutral Elixir/BEAM SDK for System One semantics: typed Noul, Choice and Score decisions, prepared evaluations, provider abstraction, batching, streaming, telemetry, OTP integration, runtime controls, model catalogs and evaluation tooling. TypeSafe is the first built-in provider via typesafe_api_sdk. |
| [North-Shore-AI/nsai_gateway](https://github.com/North-Shore-AI/nsai_gateway) | 2 | Experimental | Unified API gateway for the NSAI ecosystem—authentication (JWT, API keys, OAuth2/OIDC), distributed rate limiting with burst allowance, circuit breakers, request tracing, Prometheus metrics, and service proxying. Production-ready with comprehensive observability and multi-tenant support. |
| [North-Shore-AI/tinkex](https://github.com/North-Shore-AI/tinkex) | 2 | Tier 3 | Elixir SDK for the Tinker ML platform—LoRA training, sampling, and service orchestration built on OTP, Finch, and telemetry. |
| [nshkrdotcom/execution_plane](https://github.com/nshkrdotcom/execution_plane) | 2 | Tier 3 | Execution Plane is an Elixir/OTP runtime substrate for boundary-aware AI infrastructure, unifying process execution, protocol framing, transport lifecycle, realtime streams, JSON-RPC control lanes, and future sandbox-backed placement under one composable kernel for agentic systems. |
| [nshkrdotcom/portfolio_core](https://github.com/nshkrdotcom/portfolio_core) | 2 | Experimental | Hexagonal architecture core for Elixir RAG systems. Port specifications, manifest-based config, adapter registry, and DI framework. Enables swappable vector/graph/embedding/LLM backends via clean port/adapter abstractions. Hex.pm publishable. |
| [nshkrdotcom/slither](https://github.com/nshkrdotcom/slither) | 2 | Experimental | Lightweight Elixir runtime for composing and executing Python-backed data pipelines with automatic dependency resolution, lazy evaluation, fault-tolerant stage supervision, and seamless Snakebridge/Snakepit integration for production-grade cross-language AI and scientific computing workflows on the BEAM. |
| [North-Shore-AI/nsai_registry](https://github.com/North-Shore-AI/nsai_registry) | 1 | Experimental | Service discovery and registry for the NSAI ecosystem—distributed registry with health checking, circuit breakers, multiple storage backends (ETS/PostgreSQL), PubSub event broadcasting, and comprehensive telemetry. Built on OTP with Horde-ready architecture for multi-node deployments. |
| [North-Shore-AI/nsai_work](https://github.com/North-Shore-AI/nsai_work) | 1 | Experimental | NSAI.Work - Unified job scheduler for North-Shore-AI platform |
| [North-Shore-AI/pilot](https://github.com/North-Shore-AI/pilot) | 1 | Experimental | Interactive CLI and REPL for the NSAI ecosystem—unified interface to registry, gateway, jobs, experiments, datasets, embeddings, and metrics services; tab completion with bash/zsh scripts; configurable environments; JSON output mode for scripting; escript distribution. The cockpit for North Shore AI operations. |
| [North-Shore-AI/tiktoken_ex](https://github.com/North-Shore-AI/tiktoken_ex) | 1 | Experimental | Pure Elixir TikToken-style byte-level BPE tokenizer (Kimi K2 compatible). |
| [North-Shore-AI/tinkerer](https://github.com/North-Shore-AI/tinkerer) | 1 | Experimental | Chiral Narrative Synthesis workspace for Thinker/Tinker LoRA pipelines, semantic fact-checking, telemetry, and reviewer-ready CNS docs. |
| [nshkrdotcom/citadel](https://github.com/nshkrdotcom/citadel) | 1 | Experimental | The command and control layer for the AI-powered enterprise |
| [nshkrdotcom/gepa_framework](https://github.com/nshkrdotcom/gepa_framework) | 1 | Experimental | Reusable GEPA optimizer framework for typed candidate generation, evaluation, persistence posture, tracing contracts, and deterministic prompt optimization infrastructure. |
| [nshkrdotcom/ground_plane](https://github.com/nshkrdotcom/ground_plane) | 1 | Experimental | Shared lower infrastructure monorepo for the nshkr platform core: contracts, Postgres durability helpers, projection publication glue, lease and fence primitives, replay-safe ids, and common runtime infrastructure used by outer_brain, Citadel, jido_integration, and app-facing surfaces. |
| [nshkrdotcom/inference](https://github.com/nshkrdotcom/inference) | 1 | Tier 2 | Reusable Elixir semantic inference contracts, adapters, trace metadata, and conformance tests for local CLI agents, hosted model SDKs, and governed nshkr runtime integration. |
| [nshkrdotcom/skill_ex](https://github.com/nshkrdotcom/skill_ex) | 1 | Experimental | Claude Skill Aggregator |
| [nshkrdotcom/trinity_framework](https://github.com/nshkrdotcom/trinity_framework) | 1 | Experimental | Reusable TRINITY router and coordination framework for deterministic agent routing, provider pool contracts, typed coordination patterns, and local-first AI infrastructure. |
| [North-Shore-AI/hf_hub_ex](https://github.com/North-Shore-AI/hf_hub_ex) | 0 | Experimental | Elixir client for HuggingFace Hub—dataset/model metadata, file downloads, caching, and authentication. The BEAM-native foundation for HF ecosystem ports. |
| [North-Shore-AI/hf_peft_ex](https://github.com/North-Shore-AI/hf_peft_ex) | 0 | Experimental | Elixir port of HuggingFace's PEFT (Parameter-Efficient Fine-Tuning) library. Implements LoRA, AdaLoRA, IA3, prefix tuning, prompt tuning, and 30+ state-of-the-art PEFT methods for efficient neural network adaptation. Built for the BEAM ecosystem with native Nx/Axon integration. |
| [nshkrdotcom/app_kit](https://github.com/nshkrdotcom/app_kit) | 0 | Experimental | Shared app-facing surface monorepo for the nshkr platform core: composition, wiring, host-facing surfaces, default bridges across outer_brain, Citadel, jido_integration, and read-model publication, with a stable entrypoint for product applications that should not stitch the lower stack manually. |
| [nshkrdotcom/autonomic](https://github.com/nshkrdotcom/autonomic) | 0 | Experimental | A production-oriented BEAM/OTP autonomy kernel for running an untrusted coding worker inside a disposable Linux execution domain while keeping durable authority, policy, effects, verification, recovery, and audit state in a trusted control plane. |
| [nshkrdotcom/chassis](https://github.com/nshkrdotcom/chassis) | 0 | Experimental | Spatial & deployment plane for NSHKR: standalone manager beside the stack that installs, provisions, health-checks, rolls back, and upgrades NSHKR installations. |
| [nshkrdotcom/gepa_buildout](https://github.com/nshkrdotcom/gepa_buildout) | 0 | Experimental | Deterministic GEPA buildout examples and domain task fixtures for framework validation, redacted projections, evaluation traces, and local-first AI infrastructure. |
| [nshkrdotcom/jarvis](https://github.com/nshkrdotcom/jarvis) | 0 | Experimental | The Elixir/OTP core of a personal cognitive operating system. Jarvis is designed to run event-driven workflows, maintain a world model and memory, and authorize actions through a deterministic kernel. It integrates with Menu Nook through a typed host contract and routes inference locally or to the cloud when disclosure is authorized. |
| [nshkrdotcom/nshkr](https://github.com/nshkrdotcom/nshkr) | 0 | Experimental | Experimental Elixir/OTP workspace for governed AI execution. |
| [nshkrdotcom/outer_brain](https://github.com/nshkrdotcom/outer_brain) | 0 | Experimental | Semantic runtime above Citadel for raw language intake, context assembly, model orchestration, semantic journaling, reply publication, and restart-safe intent synthesis into structured policy decisions across the stack. |
| [nshkrdotcom/plexus](https://github.com/nshkrdotcom/plexus) | 0 | Experimental | High-concurrency Elixir actor runtime for large-scale semantic graphs, search swarms, and batched model evaluation. |
| [nshkrdotcom/portfolio_index](https://github.com/nshkrdotcom/portfolio_index) | 0 | Experimental | Production adapters and pipelines for PortfolioCore. Vector stores (pgvector, Qdrant), graph stores (Neo4j), embedders (OpenAI), Broadway pipelines, advanced RAG (Self-RAG, CRAG, GraphRAG, Agentic), multi-graph federation, and observability. |
| [nshkrdotcom/portfolio_manager](https://github.com/nshkrdotcom/portfolio_manager) | 0 | Experimental | AI-native personal project intelligence system - manage, track, and search across all your repositories with semantic understanding |
| [nshkrdotcom/self_hosted_inference_bumblebee](https://github.com/nshkrdotcom/self_hosted_inference_bumblebee) | 0 | Experimental | Bumblebee/Nx runtime backend for self_hosted_inference_core |
| [nshkrdotcom/stack_lab](https://github.com/nshkrdotcom/stack_lab) | 0 | Experimental | Local distributed-development harness and proving ground for the full stack: repeatable single-node and multi-node boot, Postgres-backed durability drills, fault injection, trace plumbing, end-to-end examples, and operator-facing smoke paths for outer_brain, Citadel, jido_integration, and execution_plane development. |

<a id="category-nshkr-research"></a>

### Research

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [North-Shore-AI/cns](https://github.com/North-Shore-AI/cns) | 1 | Experimental | Chiral Narrative Synthesis - Dialectical reasoning framework for automated knowledge discovery |
| [nshkrdotcom/ChronoLedger](https://github.com/nshkrdotcom/ChronoLedger) | 1 |  | Hardware-Secured Temporal Blockchain |
| [North-Shore-AI/cns_ui](https://github.com/North-Shore-AI/cns_ui) | 0 | Experimental | Phoenix LiveView interface for CNS dialectical reasoning experiments |
| [nshkrdotcom/anti_agents](https://github.com/nshkrdotcom/anti_agents) | 0 | Experimental | Anti Agents - Inspired by Sakana AI's String Seed of Thought paper |
| [nshkrdotcom/architecture_mechanics](https://github.com/nshkrdotcom/architecture_mechanics) | 0 |  | Synthetic ground-truth lab for testing how sequence-mixing architectures shape transport, feature geometry, overwrite behavior, and causal legibility. |
| [nshkrdotcom/attention_lab](https://github.com/nshkrdotcom/attention_lab) | 0 |  | Controlled GPT pretraining and mechanistic-interpretability harness for testing alternative attention architectures against matched baselines. |
| [nshkrdotcom/EADS](https://github.com/nshkrdotcom/EADS) | 0 |  | Evolutionary Autonomous Development System |
| [nshkrdotcom/gct](https://github.com/nshkrdotcom/gct) | 0 |  | Leakage-resistant experiments testing contextual transport and latent-coordinate structure across Qwen3-4B and Phi-4-mini, with frozen controls and reproducible reports. |
| [nshkrdotcom/latent_investigator](https://github.com/nshkrdotcom/latent_investigator) | 0 | Experimental | Deterministic epistemic investigation core, causal hypothesis exploration engine, and strategic-network benchmark evaluating structured causal reasoning against monolithic LLM baselines. |
| [nshkrdotcom/learning](https://github.com/nshkrdotcom/learning) | 0 |  | Mechanistic-interpretability experiments, research records, and ML visualization tools, including SELF-GROUND and construct-mismatch studies. |
| [nshkrdotcom/mil](https://github.com/nshkrdotcom/mil) | 0 |  | Local mechanistic-interpretability workbench with IPython capture, activation patching, SAE analysis, controls, and reproducible visual artifacts. |
| [nshkrdotcom/mwb](https://github.com/nshkrdotcom/mwb) | 0 |  | Mechanistic Workbench (mwb): Local-first mechanistic interpretability workbench for IPython research, agent-readable state, artifact validation, evidence graphs, claim-safe MechanismCards, provenance, run ledgers, SAE/TransformerLens workflows, and reproducible MI experiments |
| [nshkrdotcom/superposition_zoo](https://github.com/nshkrdotcom/superposition_zoo) | 0 |  | A research harness for studying how sequence-mixing architectures (softmax attention, linear attention, state-space models, delta-rule associative memory, and more) causally shape superposition and feature isolation in learned representations, using ground-truth synthetic benchmarks instead of natural-language probing. |

<a id="category-nshkr-medical"></a>

### Medical & Clinical Systems

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/med_ex](https://github.com/nshkrdotcom/med_ex) | 1 | Tier 1 | MedEx: Measurements, Events & Devices. A high-integrity Elixir foundation for real-time instrumentation, combining fault-tolerant OTP, WebRTC/Opus, synchronized signal acquisition, auditable device control, and verifiable recording. Designed for medical, industrial, scientific, and other demanding connected-device applications. |
| [nshkrdotcom/med_fabric](https://github.com/nshkrdotcom/med_fabric) | 0 | Tier 2 | MedFabric: The open-source, Elixir-native framework for the next generation of connected medical devices and real-time healthcare. Unifying WebRTC/Opus, Phoenix LiveView, clinical signals, device telemetry, AI, and FHIR through a pure functional core and fault-tolerant OTP runtime. |
| [nshkrdotcom/medlum](https://github.com/nshkrdotcom/medlum) | 0 | Experimental | Traceable medical AI reporting & clinical document analytics platform built with Elixir, Phoenix LiveView 1.1, Ecto/PostgreSQL, and Oban. Features multi-backend Docling PDF ingestion (local CPU/GPU & cloud), Gemini structured clinical summaries with citation provenance & confidence scoring, RBAC, and passwordless magic-link auth. |
| [nshkrdotcom/medlum_lab](https://github.com/nshkrdotcom/medlum_lab) | 0 | Experimental | Edge-deployed medical AI & clinical verification lab: Elixir libraries for local medical LLMs (MedlumLlm, BioClinicalBERT, NER, SNOMED/ICD-10/RxNorm/LOINC ontologies via Ollama), 5-agent hallucination verification, synthetic EHR data (Synthea, SDV, DoppelGANger), and FHIR/OMOP/MONAI pipelines. |

<a id="category-nshkr-ml"></a>

### ML & Learning

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/micrograd_ex](https://github.com/nshkrdotcom/micrograd_ex) | 1 | Experimental | Micrograd, implemented in Elixir |
| [nshkrdotcom/ml_musings](https://github.com/nshkrdotcom/ml_musings) | 0 | Experimental | Foundations: A premium, hands-on educational curriculum exploring high-dimensional geometry, measure concentration, linear probing, self-attention routing, PEFT (LoRA and SVD surgery), evolution strategies, and sparse Mixture of Experts (MoE) gating. Written from scratch in Numerical Elixir (Nx) and compiled via EXLA. |

<a id="category-nshkr-security"></a>

### Security

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/GUARDRAIL](https://github.com/nshkrdotcom/GUARDRAIL) | 17 |  | GUARDRAIL - MCP Security - Gateway for Unified Access, Resource Delegation, and Risk-Attenuating Information Limits |
| [nshkrdotcom/ASKA](https://github.com/nshkrdotcom/ASKA) | 12 |  | Secure Computing in the AI age |
| [nshkrdotcom/pqc-hqc](https://github.com/nshkrdotcom/pqc-hqc) | 8 |  | Post-quantum cryptographic implementation of HQC (Hamming Quasi-Cyclic) - a NIST PQC candidate for quantum-resistant key encapsulation using code-based cryptography |
| [nshkrdotcom/Shield](https://github.com/nshkrdotcom/Shield) | 0 |  | SHIELD: Secure Hierarchical Inter-agent Layer for Distributed Environments |

<a id="category-nshkr-verification"></a>

### Verification

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/hold_ledger](https://github.com/nshkrdotcom/hold_ledger) | 3 | Tier 1 | Learn formal verification in Elixir with Lynx and Lean through a working payment authorization ledger. Runnable examples show how to use coding agents to write and challenge specifications, prove behavior, and review what the proofs establish. Includes an independent specification, property tests, and journaled OTP recovery. |

<a id="category-nshkr-schema"></a>

### Schema

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/exdantic](https://github.com/nshkrdotcom/exdantic) | 12 | Experimental | A powerful, flexible schema definition and validation library for Elixir, inspired by Python's Pydantic. |
| [nshkrdotcom/sinter](https://github.com/nshkrdotcom/sinter) | 10 | Tier 3 | Unified schema definition, validation, and JSON generation for Elixir |
| [nshkrdotcom/perimeter](https://github.com/nshkrdotcom/perimeter) | 6 | Experimental | Advanced typing and type validation mechanism for Elixir - runtime type checking and contract enforcement for BEAM applications |
| [North-Shore-AI/batch_ir](https://github.com/North-Shore-AI/batch_ir) | 0 | Experimental | Batch IR for standardized data interchange across training and inference backends. Covers text/token/chat/instruct batch types with encoding, validation, and portable schemas. |

<a id="category-nshkr-testing"></a>

### Testing

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/supertester](https://github.com/nshkrdotcom/supertester) | 13 | Tier 3 | A battle-hardened testing toolkit for building robust and resilient Elixir & OTP applications. |
| [nshkrdotcom/playwriter](https://github.com/nshkrdotcom/playwriter) | 5 | Tier 3 | Elixir WSL-to-Windows browser integration |
| [nshkrdotcom/cluster_test](https://github.com/nshkrdotcom/cluster_test) | 4 | Experimental | Distributed Erlang/Elixir test cluster management via Mix tasks |
| [nshkrdotcom/sandbox](https://github.com/nshkrdotcom/sandbox) | 4 | Experimental | Isolated OTP application management system for Elixir/Erlang |

<a id="category-nshkr-observability"></a>

### Observability

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/foundation](https://github.com/nshkrdotcom/foundation) | 12 | Tier 3 | Elixir infrastructure and Observability Library |
| [nshkrdotcom/AITrace](https://github.com/nshkrdotcom/AITrace) | 2 | Experimental | The unified observability layer for the AI Control Plane |
| [nshkrdotcom/telemetry_reporter](https://github.com/nshkrdotcom/telemetry_reporter) | 1 | Experimental | Pachka-powered telemetry reporter for Elixir that batches client-side events, supports pluggable transports and :telemetry forwarding, and drains reliably on shutdown. |
| [North-Shore-AI/lineage_ir](https://github.com/North-Shore-AI/lineage_ir) | 0 | Experimental | Lineage IR for cross-system traces, spans, artifacts, and provenance edges. Provides a shared event envelope and sink interface for consolidation across runtimes. |

<a id="category-nshkr-devtools"></a>

### Developer Tools

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/ex_dbg](https://github.com/nshkrdotcom/ex_dbg) | 10 | Experimental | State-of-the-Art Introspection and Debugging System for Elixir/Phoenix Applications |
| [nshkrdotcom/dexterity](https://github.com/nshkrdotcom/dexterity) | 6 | Tier 3 | Code Intelligence: Token-budgeted codebase context for Elixir agents. Solves context window limitations by providing a deterministic Elixir semantic graph and agent-ready Repo Map for LLMs. |
| [nshkrdotcom/beam_probe](https://github.com/nshkrdotcom/beam_probe) | 5 | Experimental | AI-Powered Execution Cinema Debugger for Elixir/BEAM |
| [nshkrdotcom/elixir_scope](https://github.com/nshkrdotcom/elixir_scope) | 4 | Experimental | Static semantic analysis for Elixir and the BEAM, combining source code, compiler evidence, and program dependence graphs to model calls, data flow, OTP actors, messaging, state transitions, supervision, and effects. |
| [nshkrdotcom/beam_audit](https://github.com/nshkrdotcom/beam_audit) | 3 | Tier 2 | Reproducible first-party security auditing for Elixir and BEAM repositories. Combines deterministic structural discovery, semantic analysis, scoped AI-assisted vulnerability adjudication, resumable evidence accounting, and actionable security reports using existing BEAM tooling. |
| [nshkrdotcom/elixir_dashboard](https://github.com/nshkrdotcom/elixir_dashboard) | 3 | Experimental | A Phoenix LiveView performance monitoring dashboard for tracking slow endpoints and database queries |
| [nshkrdotcom/prompt_runner_sdk](https://github.com/nshkrdotcom/prompt_runner_sdk) | 2 | Tier 3 | Prompt Runner SDK - Elixir toolkit for orchestrating multi-step prompt executions with Claude Code SDK and Codex SDK. Streaming output, progress tracking, multi-repo commits, configurable LLM backends with per-prompt overrides, and automatic git integration. |
| [nshkrdotcom/atlas_once](https://github.com/nshkrdotcom/atlas_once) | 1 |  | Atlas Once is a filesystem-first personal memory system and Unix-native context engineering toolkit for capture, retrieval, durable notes, session tracking, repo bundling, and LLM-ready exports built from plain files, Python CLIs, and composable shell workflows. |
| [nshkrdotcom/blitz](https://github.com/nshkrdotcom/blitz) | 1 | Tier 1 | Small parallel command runner for Elixir and Mix workspaces that executes isolated shell commands with bounded concurrency, readable prefixed output, and structured aggregated failures for monorepo tooling and internal developer workflows. |
| [nshkrdotcom/elixir_agent_debug](https://github.com/nshkrdotcom/elixir_agent_debug) | 1 |  | Evidence-first Elixir & OTP debugging layer for Claude Code CLI and Codex CLI. |
| [nshkrdotcom/elixir_tracer](https://github.com/nshkrdotcom/elixir_tracer) | 1 | Experimental | Local-first observability for Elixir with New Relic API parity |
| [nshkrdotcom/pristine](https://github.com/nshkrdotcom/pristine) | 1 | Tier 3 | Shared runtime substrate and build-time bridge for first-party OpenAPI-based Elixir SDKs, including request execution, Foundation runtime wiring, and OAuth2 helpers. |
| [nshkrdotcom/weld](https://github.com/nshkrdotcom/weld) | 1 | Featured | Deterministic Hex package projection for Elixir monorepos: audit app identities, assemble selected Mix projects into one publishable package, and verify the generated artifact end to end. |
| [nshkrdotcom/alkahest](https://github.com/nshkrdotcom/alkahest) | 0 | Experimental | Reusable Temporal facade, typed workflow-control contracts, Elixir client, and official-SDK gateway/worker substrate for durable distributed agentic systems. |
| [nshkrdotcom/beamcompass](https://github.com/nshkrdotcom/beamcompass) | 0 |  | Elixir/OTP behavioral architecture navigator with source-grounded analysis, architecture projections, and self-contained HTML reports. |
| [nshkrdotcom/coolify_ex](https://github.com/nshkrdotcom/coolify_ex) | 0 | Experimental | Generic Elixir tooling for triggering, monitoring, and verifying Coolify deployments from a workstation or remote server, with support for top-level Mix apps and monorepos. |
| [nshkrdotcom/grand](https://github.com/nshkrdotcom/grand) | 0 | Experimental | Source-grounded requirements and assurance tooling in Elixir, with versioned behavioral evidence, auditable decisions, and explicit verification limits. |
| [nshkrdotcom/portfolio_coder](https://github.com/nshkrdotcom/portfolio_coder) | 0 | Experimental | Code Intelligence Platform: Repository analysis, semantic code search, dependency graphs, and AI-powered code understanding built on the Portfolio RAG ecosystem. Features multi-language parsing (Elixir, Python, JavaScript, TypeScript), AST-aware chunking, call graph analysis, and intelligent code agents for review, refactoring, and documentation. |
| [nshkrdotcom/prismatic](https://github.com/nshkrdotcom/prismatic) | 0 | Experimental | GraphQL-native Elixir SDK platform and monorepo for schema-driven providers, built as the document-first sibling to Pristine with shared runtime, code generation, provider verification, and workspace tooling for thin, configuration-driven client SDKs. |
| [nshkrdotcom/tax](https://github.com/nshkrdotcom/tax) | 0 | Experimental | Tax is the machinery workbench for inspecting how software behaves. It connects source code, mechanisms, state transitions, formal laws, experiments, and runtime evidence through a shared semantic model. Its first iteration is a self-inspecting Elixir/Phoenix workbench for OTP and distributed systems, with an interactive offline preview. |

<a id="category-nshkr-otp"></a>

### OTP

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/superlearner](https://github.com/nshkrdotcom/superlearner) | 7 | Experimental | OTP Supervisor Educational Platform |
| [nshkrdotcom/apex](https://github.com/nshkrdotcom/apex) | 3 | Experimental | Core Apex framework for OTP supervision and monitoring |
| [nshkrdotcom/apex_ui](https://github.com/nshkrdotcom/apex_ui) | 3 | Experimental | Web UI for Apex OTP supervision and monitoring tools |
| [nshkrdotcom/arsenal](https://github.com/nshkrdotcom/arsenal) | 3 | Experimental | Metaprogramming framework for automatic REST API generation from OTP operations |
| [nshkrdotcom/arsenal_plug](https://github.com/nshkrdotcom/arsenal_plug) | 3 | Experimental | Phoenix/Plug adapter for Apex Arsenal framework |
| [nshkrdotcom/sub](https://github.com/nshkrdotcom/sub) | 0 | Experimental | Elixir/OTP library for Linux and Windows subprocesses with Rust process guardians. Binary stdin, stdout and stderr, interactive terminals, backpressure and process-tree cancellation. Processes terminate with the BEAM by default; opt into recovery to reconnect to the same surviving process and replay retained output after a VM restart. |

<a id="category-nshkr-data"></a>

### Data

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [North-Shore-AI/ex_topology](https://github.com/North-Shore-AI/ex_topology) | 2 | Experimental | Pure Elixir library for graph topology, TDA, and computational topology |
| [nshkrdotcom/duckdb_ex](https://github.com/nshkrdotcom/duckdb_ex) | 2 | Experimental | DuckDB driver client in Elixir |
| [nshkrdotcom/weaviate_ex](https://github.com/nshkrdotcom/weaviate_ex) | 2 | Experimental | Modern Elixir client for Weaviate vector database with health checks and friendly error messages |
| [North-Shore-AI/embed_ex](https://github.com/North-Shore-AI/embed_ex) | 1 | Experimental | Vector embeddings service for Elixir—multi-provider support (OpenAI, Cohere, Voyage AI), intelligent caching with Cachex, batch processing with rate limiting, Nx-powered similarity computations, k-means/DBSCAN clustering, semantic deduplication, and ETS-based vector storage. Built for CNS and ML pipelines. |
| [North-Shore-AI/nx_penalties](https://github.com/North-Shore-AI/nx_penalties) | 0 | Experimental | Composable regularization penalties for Elixir Nx. L1/L2/Elastic Net, KL divergence, entropy, consistency, gradient penalty, orthogonality. Pure Nx.Defn for JIT across EXLA/Torchx. Pipeline composition and Axon.Loop integration. |

<a id="category-nshkr-crucible"></a>

### Crucible Stack

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [North-Shore-AI/LlmGuard](https://github.com/North-Shore-AI/LlmGuard) | 15 | Experimental | AI Firewall and guardrails for LLM-based Elixir applications |
| [North-Shore-AI/crucible_examples](https://github.com/North-Shore-AI/crucible_examples) | 1 | Experimental | Interactive Phoenix LiveView demonstrations of the Crucible Framework - showcasing ensemble voting, request hedging, statistical analysis, and more with mock LLMs |
| [North-Shore-AI/crucible_harness](https://github.com/North-Shore-AI/crucible_harness) | 1 | Experimental | Experimental research framework for running AI benchmarks at scale |
| [North-Shore-AI/crucible_hedging](https://github.com/North-Shore-AI/crucible_hedging) | 1 | Experimental | Request hedging for tail latency reduction in distributed systems |
| [North-Shore-AI/crucible_tensor_patch](https://github.com/North-Shore-AI/crucible_tensor_patch) | 1 | Experimental | Deterministic tensor patch plans, patch application, and tensor path traversal for neural network model surgery. |
| [North-Shore-AI/crucible_ui](https://github.com/North-Shore-AI/crucible_ui) | 1 | Experimental | Phoenix LiveView dashboard for the Crucible ML reliability stack |
| [North-Shore-AI/crucible_xai](https://github.com/North-Shore-AI/crucible_xai) | 1 | Experimental | Explainable AI (XAI) tools for the Crucible framework |
| [North-Shore-AI/ExFairness](https://github.com/North-Shore-AI/ExFairness) | 1 | Experimental | Fairness and bias detection library for Elixir AI/ML systems |
| [North-Shore-AI/cns_crucible](https://github.com/North-Shore-AI/cns_crucible) | 0 | Experimental |  |
| [North-Shore-AI/crucible_adversary](https://github.com/North-Shore-AI/crucible_adversary) | 0 | Experimental | Adversarial testing and robustness evaluation for the Crucible framework |
| [North-Shore-AI/crucible_bench](https://github.com/North-Shore-AI/crucible_bench) | 0 | Experimental | Statistical testing and analysis framework for AI research |
| [North-Shore-AI/crucible_bumblebee](https://github.com/North-Shore-AI/crucible_bumblebee) | 0 | Experimental | Bumblebee, Axon, and Nx adapter layer for compiling Crucible tap plans into model runs, hooks, traces, and decode steering. |
| [North-Shore-AI/crucible_datasets](https://github.com/North-Shore-AI/crucible_datasets) | 0 | Experimental | Dataset management and caching for AI research benchmarks |
| [North-Shore-AI/crucible_deployment](https://github.com/North-Shore-AI/crucible_deployment) | 0 | Experimental | ML model deployment for the Crucible ecosystem. vLLM and Ollama integration, canary deployments, A/B testing, traffic routing, health checks, rollback strategies, and inference serving for Elixir-based ML workflows. |
| [North-Shore-AI/crucible_ensemble](https://github.com/North-Shore-AI/crucible_ensemble) | 0 | Experimental | Multi-model ensemble voting strategies for LLM reliability |
| [North-Shore-AI/crucible_factorization](https://github.com/North-Shore-AI/crucible_factorization) | 0 | Experimental | Nx SVD/SVF factorization primitives for neural network model surgery and TRINITY artifact export. |
| [North-Shore-AI/crucible_feedback](https://github.com/North-Shore-AI/crucible_feedback) | 0 | Experimental | ML feedback loop management for the Crucible ecosystem. Quality monitoring, data drift detection, model performance tracking, data curation, active learning, human-in-the-loop workflows, and continuous improvement for Elixir-based ML. |
| [North-Shore-AI/crucible_framework](https://github.com/North-Shore-AI/crucible_framework) | 0 | Experimental | CrucibleFramework: A scientific platform for LLM reliability research on the BEAM |
| [North-Shore-AI/crucible_ir](https://github.com/North-Shore-AI/crucible_ir) | 0 | Experimental | Intermediate Representation for the Crucible ML reliability ecosystem |
| [North-Shore-AI/crucible_kitchen](https://github.com/North-Shore-AI/crucible_kitchen) | 0 | Experimental | Industrial ML training orchestration - backend-agnostic workflow engine for supervised, reinforcement, and preference learning. Provides composable workflows, declarative stage DSL, comprehensive telemetry, and port/adapter patterns for any ML backend. The missing orchestration layer that makes ML cookbooks trivially thin. |
| [North-Shore-AI/crucible_model_registry](https://github.com/North-Shore-AI/crucible_model_registry) | 0 | Experimental | ML model registry for the Crucible ecosystem. Artifact storage, model versioning, lineage tracking, metadata management, model comparison, reproducibility, and integration with training pipelines for Elixir-based ML workflows. |
| [North-Shore-AI/crucible_policy](https://github.com/North-Shore-AI/crucible_policy) | 0 | Experimental | Routing, gating, fusion, uncertainty, verifier, shared memory, and steering decision contracts over Crucible signal traces. |
| [North-Shore-AI/crucible_provider_contracts](https://github.com/North-Shore-AI/crucible_provider_contracts) | 0 | Experimental | Formal Provider behaviour, ABI specifications, shared structs, and contract test suites for Crucible model and robotics providers. |
| [North-Shore-AI/crucible_safetensors](https://github.com/North-Shore-AI/crucible_safetensors) | 0 | Experimental | SafeTensors parsing, validation, bounded slicing, checksums, deterministic writing, and row-chunk helpers for Elixir and Nx. |
| [North-Shore-AI/crucible_signal](https://github.com/North-Shore-AI/crucible_signal) | 0 | Experimental | Canonical Elixir signal ontology for transformer forward-pass artifacts, tensor summaries, capabilities, and internal-control surfaces. |
| [North-Shore-AI/crucible_signal_trace](https://github.com/North-Shore-AI/crucible_signal_trace) | 0 | Experimental | Bounded forward-pass trace schema and persistence helpers for Crucible signal captures, layer trajectories, and decode telemetry. |
| [North-Shore-AI/crucible_tap](https://github.com/North-Shore-AI/crucible_tap) | 0 | Experimental | Tap-plan and probe-contract library for selecting, bounding, and negotiating model-internal forward-pass observations. |
| [North-Shore-AI/crucible_telemetry](https://github.com/North-Shore-AI/crucible_telemetry) | 0 | Experimental | Advanced telemetry collection and analysis for AI research |
| [North-Shore-AI/crucible_trace](https://github.com/North-Shore-AI/crucible_trace) | 0 | Experimental | Structured causal reasoning chain logging for LLM transparency |
| [North-Shore-AI/crucible_train](https://github.com/North-Shore-AI/crucible_train) | 0 | Experimental | ML training orchestration for the Crucible ecosystem. Distributed training, hyperparameter optimization, checkpointing, model versioning, metrics collection, early stopping, LR scheduling, gradient accumulation, and mixed precision training with Nx/Scholar integration. |
| [North-Shore-AI/datasets_ex](https://github.com/North-Shore-AI/datasets_ex) | 0 | Experimental | Dataset management library for ML experiments—loaders for SciFact, FEVER, GSM8K, HumanEval, MMLU, TruthfulQA, HellaSwag; git-like versioning with lineage tracking; transformation pipelines; quality validation with schema checks and duplicate detection; GenStage streaming for large datasets. Built for reproducible AI research. |
| [North-Shore-AI/eval_ex](https://github.com/North-Shore-AI/eval_ex) | 0 | Experimental | Model evaluation harness for standardized benchmarking—comprehensive metrics (F1, BLEU, ROUGE, METEOR, BERTScore, pass@k), statistical analysis (confidence intervals, effect size, bootstrap CI, ANOVA), multi-model comparison, and report generation. Research-grade evaluation for LLM and ML experiments. |
| [North-Shore-AI/ExDataCheck](https://github.com/North-Shore-AI/ExDataCheck) | 0 | Experimental | Data validation and quality library for ML pipelines in Elixir |
| [North-Shore-AI/hf_datasets_ex](https://github.com/North-Shore-AI/hf_datasets_ex) | 0 | Experimental | HuggingFace Datasets for Elixir - A native Elixir port of the popular HuggingFace datasets library. Stream, load, and process ML datasets from the HuggingFace Hub with full BEAM/OTP integration. Supports Parquet streaming, dataset splitting, shuffling, and seamless integration with Nx tensors for machine learning workflows. |
| [North-Shore-AI/metrics_ex](https://github.com/North-Shore-AI/metrics_ex) | 0 | Experimental | Metrics aggregation and alerting for ML experiments—multi-backend export (Prometheus, InfluxDB, Datadog, OpenTelemetry), advanced aggregations (percentiles, histograms, moving averages), threshold-based alerting with anomaly detection (z-score, IQR), and time-series storage. Research-grade observability for the NSAI ecosystem. |
| [North-Shore-AI/training_ir](https://github.com/North-Shore-AI/training_ir) | 0 | Experimental | Training IR for reproducible ML jobs across Crucible and Kitchen. Defines model specs, adapters, learning config, checkpointing, validation, and resource envelopes to standardize training pipelines. |

<a id="category-nshkr-ingot"></a>

### Ingot Stack

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [North-Shore-AI/forge](https://github.com/North-Shore-AI/forge) | 2 | Experimental | Sample factory library for generating, transforming, and computing measurements on samples |
| [North-Shore-AI/anvil](https://github.com/North-Shore-AI/anvil) | 1 | Experimental | Labeling queue library for managing human labeling workflows |
| [North-Shore-AI/ingot](https://github.com/North-Shore-AI/ingot) | 1 | Experimental | Phoenix LiveView interface for sample generation and human labeling workflows |
| [North-Shore-AI/labeling_ir](https://github.com/North-Shore-AI/labeling_ir) | 1 | Experimental | Shared IR structs for the North Shore labeling stack (Forge/Anvil/Ingot) — typed datasets, samples, assignments, labels, artifacts, and evaluation runs for labeling workflows |

<a id="category-nshkr-ui"></a>

### User Interface

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/switchyard](https://github.com/nshkrdotcom/switchyard) | 4 | Experimental | Terminal-native operator workbench monorepo for multi-site terminal applications, local control-plane orchestration, daemon-backed process and log management, and pluggable domain sites such as Jido Hive, built as a non-umbrella Elixir workspace with Blitz and Weld. |

<a id="category-nshkr-omarchy"></a>

### Omarchy

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/omarchy-beam-deck](https://github.com/nshkrdotcom/omarchy-beam-deck) | 4 | Experimental | Host-aware BEAM and OTP control plane for Omarchy Quattro. Observes every local and distributed BEAM VM, manages host scheduler budgets and density, detects process pathologies and mailbox backpressure, visualizes supervision and cluster topology, and provides reversible runtime controls with zero application instrumentation required. |
| [nshkrdotcom/omarchy-chronicle](https://github.com/nshkrdotcom/omarchy-chronicle) | 0 |  | Local-first desktop incident flight recorder for Omarchy: provenance-rich timelines, surrounding-event context, repeat counts, equal-window comparisons, pressure history, bookmarks, saved investigations and private JSON or Markdown handoffs. Native QML interface; local recording with explicit limits; no automatic repairs. |
| [nshkrdotcom/omarchy-tactical-display](https://github.com/nshkrdotcom/omarchy-tactical-display) | 0 |  | Ephemeral fullscreen network connection field instrument for Omarchy Quattro. Visualizes local process-to-remote socket topology, directional traffic, bound listeners, and kernel queue pressure in real time—summoned instantly as an overlay instrument with zero daemons, no packet capture, and no root privileges required. |

<a id="category-nshkr-utility"></a>

### Utilities

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/youtube_audio_dl](https://github.com/nshkrdotcom/youtube_audio_dl) | 3 | Experimental | Download high-quality audio from YouTube as MP3 files using Elixir. Features 104 music genres, duration filtering, per-genre caching, C++ DSP filters, and ML-based transient detection. |
| [nshkrdotcom/multipart_ex](https://github.com/nshkrdotcom/multipart_ex) | 1 | Experimental | Client-agnostic multipart/form-data builder for Elixir with explicit file inputs, stream-first encoding, configurable form serialization, and adapters for common HTTP clients. |
| [nshkrdotcom/tools](https://github.com/nshkrdotcom/tools) | 1 | Experimental | Utility library and helper functions for Elixir development - common patterns, debugging aids, and productivity tools |
| [North-Shore-AI/chz_ex](https://github.com/North-Shore-AI/chz_ex) | 0 | Experimental | Elixir port of OpenAI's chz library - a powerful configuration management system for building composable, type-safe command-line interfaces with hierarchical configuration, environment variable support, and flexible argument parsing |

<a id="category-nshkr-ai-research"></a>

### AI Research

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/esc](https://github.com/nshkrdotcom/esc) | 0 |  | Epistemic State Compilation (ESC): Separating persistent epistemic state from LLM cognition |

<a id="category-nshkr-ai-tools"></a>

### AI Tools

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/fount](https://github.com/nshkrdotcom/fount) | 2 | Experimental | Screenplay writing, analysis, and revision engine with a structured script model, lossless Fountain round-tripping, stable scene and element identities, revision history, deterministic editing, semantic investigation, and controlled AI-assisted creative workflows. |

<a id="category-nshkr-ecosystem"></a>

### Ecosystem

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/portfolio_registry](https://github.com/nshkrdotcom/portfolio_registry) | 0 |  | Canonical machine-readable registry for the complete nshkrdotcom portfolio, with stable repository and Mix-project identities, composable platform views, operational profiles, drift evidence, and clean integration with generic workspace and release tooling. |

<a id="category-nshkr-misc"></a>

### Misc

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/prappy](https://github.com/nshkrdotcom/prappy) | 0 |  | Prappy is a collection of native Windows apps built in C++20. It currently includes a workbench for maps, particles, and real-time graphics, plus a compact music player for local files. The apps share a repo, but each has its own code, dependencies, and build instructions so you can build and use them separately. |

<a id="category-nshkr-ml-research"></a>

### ML Research

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/cgl](https://github.com/nshkrdotcom/cgl) | 0 |  | Causal Generalization Laboratory — Predicting and Controlling Global Behavioral Change During Fine-Tuning, Continued Adaptation, and Skill Composition in Open-Weight Language Models |

<a id="category-nshkr-tools"></a>

### Tools

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/mix_workspace_ops](https://github.com/nshkrdotcom/mix_workspace_ops) | 0 | Experimental | Operator-first Elixir workspace tooling for safe local sibling dependency overlays, dependency-DAG planning, isolated Mix execution, reproducible Hex verification, and fail-closed releases across standalone projects and ponchos. |

<a id="category-uncategorized"></a>

### Other Projects

| Repository | Stars | Status | Description |
|---|---:|---|---|
| [nshkrdotcom/docs](https://github.com/nshkrdotcom/docs) | 2 |  | Docs |
| [nshkrdotcom/HackTUI-Hermes-Jido](https://github.com/nshkrdotcom/HackTUI-Hermes-Jido) | 2 |  | HackTUI is a terminal-first purple-team AI powered security operations platform built in Elixir on the BEAM. |
| [nshkrdotcom/nshkrdotcom](https://github.com/nshkrdotcom/nshkrdotcom) | 2 |  | Personal GitHub profile README with Elixir/AI projects and LLM reliability research |
| [nshkrdotcom/jido_integration](https://github.com/nshkrdotcom/jido_integration) | 0 | Experimental |  |
| [nshkrdotcom/reach_demo](https://github.com/nshkrdotcom/reach_demo) | 0 | Experimental | Minimal, reproducible Elixir projects investigating Reach 2.8.4 limitations in GenServer state flow, message passing, supervision analysis, graph identities, and macro-to-BEAM source mapping. |
| [nshkrdotcom/req_llm_zai](https://github.com/nshkrdotcom/req_llm_zai) | 0 |  | Z.AI provider for ReqLLM - OpenAI-compatible GLM models |


<!-- ATLAS END -->

## Related

| Resource | Description |
|----------|-------------|
| [@North-Shore-AI](https://github.com/North-Shore-AI) | Organization-level ML reliability, experimentation, labeling, and research stacks |
| [nsai.online](https://nsai.online) | Organization site and ecosystem entry point |
| [nsai.space](https://nsai.space) | Research, experiments, and long-form exploration |
| [nsai.store](https://nsai.store) | Package and distribution catalog |
