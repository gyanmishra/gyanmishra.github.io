---
title: "Post title goes here"
description: "One-sentence summary of the post, used in search results and link previews."
---

<!--
HOW TO WRITE A NEW POST
1. Copy this file to p/<short-name>.md, e.g. p/scrnaseq-qc.md (it will live at /p/scrnaseq-qc).
2. Change the title and description above, then replace the text below.
3. Add a line for it at the top of the list in p/blogs.md.
4. Run `make` and refresh the browser.
-->

*28 November 2026 · 5 min read*

Start with a short paragraph that says what the post is about and why it matters. One or two sentences is enough.

## Background

Explain the context. You can use **bold**, *italics*, `inline code`, and [links](https://www.bioconductor.org/).

## Method

Steps or lists work as usual:

1. Align reads with HISAT2.
2. Count features with featureCounts.
3. Test for differential expression with DESeq2.

Code blocks get monospace formatting:

```r
library(DESeq2)
dds <- DESeqDataSetFromMatrix(counts, colData = meta, design = ~ condition)
dds <- DESeq(dds)
res <- results(dds)
```

```sh
hisat2 -x genome_index -1 sample_R1.fq.gz -2 sample_R2.fq.gz | samtools sort -o sample.bam
```

## Results

Figures go in `files/`. To add one, save it there and write `![Caption](/files/figure-name.png)` on its own line.

Tables work too:

| Sample | Reads (M) | Alignment rate |
| --- | --- | --- |
| Control_1 | 42.1 | 96.3% |
| Treated_1 | 39.8 | 95.7% |

> Quotes or key takeaways can go in a block like this.

## Takeaways

- Summarize the main point.
- Link to code: [GitHub](https://github.com/gyanmishra).

---

[← All posts](/p/blogs.html) · [Home](/)
