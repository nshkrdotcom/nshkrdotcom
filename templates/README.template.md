<p>
  <a href="https://nshkr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="assets/nshkr-banner-dark.svg">
      <source media="(prefers-color-scheme: light)" srcset="assets/nshkr-banner-light.svg">
      <img alt="NSHkr.com: North Shore Hacker &amp; Systems Lab" src="assets/nshkr-banner-light.svg" width="100%">
    </picture>
  </a>
</p>

**NSHkr** (`/ˈnɪʃ.kər/`, *"nish-ker"*) is an independent hacker and systems lab on Oahu, using hacker in the original builder sense across systems engineering, applied research, and product architecture. Working across Rust, C17, Lean 4, Python, and Elixir/OTP: shipping maintained libraries, publishing preregistered ML experiments (including clean nulls), delivering private systems work, and spiking boldly across domains.

[nshkr.com](https://nshkr.com) · [Field Log](https://nshkr.com/#field-log) · [Ecosystem](https://nshkr.com/ecosystem/) · [Blog](https://nshkr.com/blog/) · [ASKA](https://nshkr.com/aska/) · [ChronoLedger](https://nshkr.com/chronoledger/) · [Colophon](https://nshkr.com/colophon/) · [For Agents](https://nshkr.com/for-agents/)

{{SNAPSHOT}}

## Recent Activity

{{RECENT_ACTIVITY}}

## Seven Frontiers

{{FRONTIERS}}

## Selected Private Systems Work

| Build | Stack | Window | Summary |
|---|---|---|---|
| **Revisable-Future Real-Time Streaming Protocol** | `Elixir / C++ / WASM / TypeScript / WebAudio` | `Private · Jul-Aug 2026` | Custom interactive streaming protocol featuring long client-buffered futures, client-steered deterministic server re-rendering, sample-accurate timely candidate splicing, and atomic future invalidation and rebuffering over WebSocket/Opus to WebAudio AudioWorklet, with durable session recovery across server restarts. |
| **AWS / Python Data Pipeline Evolution & Domain-Driven Elixir Prototype** | `Python / AWS / Elixir` | `Private · Oct 2025 - Jan 2026` | Evolved an existing large-scale AWS and Python data processing pipeline across Lambda, Step Functions migrations, EC2, and surrounding cloud services, while designing and spiking a domain-driven Elixir/OTP prototype to explore an alternative fault-tolerant execution model. |

## Open Research

Preregistered experiments with explicit controls, artifacts, and claim boundaries: a decoder is not a mechanism, an internally coherent operator is not automatically useful, and a clean null is still a result.

- [CGL: Causal Generalization Laboratory](https://github.com/nshkrdotcom/cgl): ten linked experiment families testing how fine-tuning, continued adaptation, and skill composition alter open-weight model behavior. [Research plan](https://github.com/nshkrdotcom/cgl/blob/main/docs/RESEARCH_PLAN.md)
- [Geometry of Conditional Truth](https://github.com/nshkrdotcom/gct): cross-model Qwen3-4B and Phi-4-mini replication. Across eight preregistered endpoints, Phi supported one and Qwen supported none; both remained Level 1 of 6. [Cross-model report](https://github.com/nshkrdotcom/gct/blob/main/REPORT_CROSS_MODEL.md)
- [Architecture Mechanics](https://github.com/nshkrdotcom/architecture_mechanics), [Attention Lab](https://github.com/nshkrdotcom/attention_lab), and [Superposition Zoo](https://github.com/nshkrdotcom/superposition_zoo): controlled synthetic and matched pretraining benchmarks comparing sequence-mixing mechanisms.
- [PC-ALM](https://github.com/nshkrdotcom/pc-alm): coordinate-relaxation inference and delayed-dual dynamics in deep predictive coding (reverse order outperforms Jacobi by 9.1 pp at matched work; random asynchrony yields no gain). [Benchmark report](https://github.com/nshkrdotcom/pc-alm/blob/main/results/f0_canonical/CANONICAL_BENCHMARK_REPORT.md)
- [Latent Investigator](https://github.com/nshkrdotcom/latent_investigator): Elixir research instrument for competing causal hypotheses under partial observation and uncertain provenance.
- Workbenches and records: [mwb](https://github.com/nshkrdotcom/mwb) · [mil](https://github.com/nshkrdotcom/mil) · [circuit-tracer](https://github.com/nshkrdotcom/circuit-tracer) · [learning](https://github.com/nshkrdotcom/learning)

## Project Tiers

{{FEATURED_LINE}}

{{TIERS}}

## Experimental Architecture

The lab also builds multi-package architectural prototypes across governed AI execution (`nshkr`, `app_kit`, `mezzanine`, `outer_brain`, `citadel`, `jido_integration`, `execution_plane`, `chassis`, `AITrace`, `stack_lab`) and clinical real-time media / medical AI (`med_ex`, `med_fabric`, `medlum`, `medlum_lab`). Each prototype tests strict ownership boundaries: products own meaning, the platform owns invariants, connectors own vendor mechanics, lower runtimes emit receipts, and neither a lossy stream nor an unverified LLM summary silently becomes the record.

See the full architecture diagrams and boundary maps at [nshkr.com/ecosystem](https://nshkr.com/ecosystem/) and the chronological narrative in the [Living Field Log](https://nshkr.com/#field-log).

## Repository Atlas

| Category | Repositories |
|---|---:|
{{CATEGORY_OVERVIEW}}

<details>
<summary>Browse all {{REPO_COUNT}} repositories by category</summary>

<a id="repositories-by-category"></a>

<!-- ATLAS START -->
{{ATLAS}}
<!-- ATLAS END -->

</details>

## Related

| Resource | Description |
|----------|-------------|
| [nshkr.com](https://nshkr.com) | North Shore Hacker & Systems Lab homepage and Seven Frontiers map |
| [Living Field Log](https://nshkr.com/#field-log) | Reverse-chronological monthly dispatches, repos, and private milestones |
| [@North-Shore-AI](https://github.com/North-Shore-AI) | Organization-level ML reliability, Crucible evaluation, labeling, and training stacks |
| [Colophon](https://nshkr.com/colophon/) | Witness mark, CAD construction geometry, fixed inks, and typography |
| [For Agents](https://nshkr.com/for-agents/) | Machine-readable orientation (`/llms.txt`, `/ai.txt`, `/agents.txt`) |
