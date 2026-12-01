# Graph Report - XLR8ML_Impl  (2026-11-30)

## Corpus Check
- 168 files · ~62,737 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 512 file(s) not represented in the graph (top: .csv 110, .log 96, .sha256 89)
- WARNING: 512 of 680 files seen (75%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 297 nodes · 591 edges · 41 communities (12 shown, 29 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 11 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Community 0
- Community 1
- Community 2
- Community 3
- Community 4
- Community 5
- Community 6
- Community 7
- Community 8
- Community 9
- Community 10
- Community 11
- Community 12
- Community 13
- Community 14
- Community 15
- Community 16
- Community 17
- Community 18
- Community 19
- Community 20
- Community 21
- Community 22
- Community 24
- Community 25
- Community 26
- Community 27
- Community 28

## God Nodes (most connected - your core abstractions)
1. `main()` - 15 edges
2. `main()` - 14 edges
3. `extract_layer()` - 13 edges
4. `generate()` - 10 edges
5. `main()` - 9 edges
6. `main()` - 9 edges
7. `records()` - 8 edges
8. `isolated_model()` - 8 edges
9. `main()` - 8 edges
10. `run_case()` - 7 edges

## Surprising Connections (you probably didn't know these)
- `dma_copy()` --calls--> `copy_dma_words()`  [INFERRED]
  experiments/conv_dataflows/firmware/main.c → experiments/axi_gemm/firmware/dma_poll.h
- `main()` --calls--> `vww_input_block()`  [INFERRED]
  experiments/vww_axi/firmware/main.c → experiments/vww_axi/firmware/vww_layer.h
- `generate()` --calls--> `quantize_multiplier()`  [INFERRED]
  experiments/conv_dataflows/extract_vww_conv3x3.py → experiments/vww_axi/extract_vww_layer.py
- `generate()` --calls--> `requantize()`  [INFERRED]
  experiments/conv_dataflows/extract_vww_conv3x3.py → experiments/vww_axi/extract_vww_layer.py
- `generate()` --calls--> `isolated_model()`  [INFERRED]
  experiments/conv_dataflows/extract_vww_conv3x3.py → experiments/vww_axi/validate_litert.py

## Import Cycles
- None detected.

## Communities (41 total, 29 thin omitted)

### Community 0 - "Community 0"
Cohesion: 0.10
Nodes (20): main(), write_csv(), main(), write_csv(), axi(), isolated(), read_record(), read_utilization() (+12 more)

### Community 1 - "Community 1"
Cohesion: 0.12
Nodes (27): c_array(), fnv32(), generate(), model(), input_pixel(), layer_reference(), main(), occupied_block_hashes() (+19 more)

### Community 2 - "Community 2"
Cohesion: 0.10
Nodes (30): dma_copy(), main(), read_cycles(), run_case(), fill_pattern(), main(), read_cycles(), copy_dma_words() (+22 more)

### Community 3 - "Community 3"
Cohesion: 0.15
Nodes (12): main(), records(), records(), summarize(), tile_metrics(), validate_activity(), write_sweep(), check_outputs() (+4 more)

### Community 4 - "Community 4"
Cohesion: 0.21
Nodes (20): convolve(), convolve_full_tile(), copy_words(), cycle(), dma_copy(), fail_case(), main(), make_windows() (+12 more)

### Community 5 - "Community 5"
Cohesion: 0.14
Nodes (8): prepare(), update(), neorv(), pulp(), replace(), shared_target(), words(), xsim_sources()

### Community 6 - "Community 6"
Cohesion: 0.24
Nodes (6): main(), read_rows(), draw(), load_runs(), main(), write_csv()

### Community 7 - "Community 7"
Cohesion: 0.47
Nodes (6): hybrid_metrics(), main(), phase_metrics(), read_record(), resident_metrics(), write_record()

### Community 8 - "Community 8"
Cohesion: 0.22
Nodes (4): conv_dataflow_tile, dataflow_strip_case, exercise, tb_conv_dataflows

### Community 9 - "Community 9"
Cohesion: 0.39
Nodes (5): c_rows(), main(), reference(), write_header(), write_reference()

### Community 10 - "Community 10"
Cohesion: 0.46
Nodes (7): gemm_axi(), gemm_sw(), main(), next_int8(), pack4(), prepare_case(), read_cycles()

### Community 11 - "Community 11"
Cohesion: 0.83
Nodes (3): copy_words(), cycles(), main()

## Knowledge Gaps
- **5 isolated node(s):** `exercise`, `tb_conv_dataflows`, `fpga_bootrom`, `xilinx_clk_mngr`, `xilinx_slow_clk_mngr`
  These have ≤1 connection - possible missing edges. (Counts symbols only; 83 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **29 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `extract_layer()` connect `Community 1` to `Community 5`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **What connects `exercise`, `tb_conv_dataflows`, `fpga_bootrom` to the rest of the system?**
  _5 weakly-connected nodes found - possible missing edges._
- **Should `Community 0` be split into smaller, more focused modules?**
  _Cohesion score 0.1024390243902439 - nodes in this community are weakly interconnected._
- **Why does `isolated_model()` connect `Community 1` to `Community 5`?**
  _High betweenness centrality (0.011) - this node is a cross-community bridge._
- **Should `Community 1` be split into smaller, more focused modules?**
  _Cohesion score 0.12179487179487179 - nodes in this community are weakly interconnected._
- **Why does `model()` connect `Community 1` to `Community 0`?**
  _High betweenness centrality (0.008) - this node is a cross-community bridge._
- **Should `Community 2` be split into smaller, more focused modules?**
  _Cohesion score 0.09615384615384616 - nodes in this community are weakly interconnected._