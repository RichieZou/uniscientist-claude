# Claim Verification: Vision Transformers Are More Parameter-Efficient Than CNNs

## Claim
> Vision transformers are more parameter-efficient than CNNs

## Verdict: PARTIALLY SUPPORTED
**Confidence**: 35%

The claim is **not supported in general** and is only conditionally true under specific circumstances (very large-scale pretraining with hundreds of millions of images, and at very large model scales). Under standard training regimes and at small-to-medium model scales, modern CNNs are demonstrably more parameter-efficient than Vision Transformers.

## Sub-Claims Decomposition
1. **Sub-claim 1**: ViTs achieve comparable or better accuracy with fewer parameters than CNNs on ImageNet classification.
2. **Sub-claim 2**: ViTs require fewer parameters to reach equivalent performance when pretrained on large datasets (JFT-300M, LAION).
3. **Sub-claim 3**: ViTs scale more efficiently (accuracy-per-parameter) than CNNs as model size increases.

## Evidence

### Supporting Evidence

1. **Shape-optimized ViTs match much larger models** -- Source: [Getting ViT in Shape: Scaling Laws for Compute-Optimal Model Design (NeurIPS 2023)](https://arxiv.org/html/2305.13035v5) (Confidence: HIGH)
   - SoViT-400m/14 (428M parameters) achieves 90.3% top-1 accuracy on ImageNet, surpassing ViT-g/14 (1,011M parameters) at 90.2%.
   - This represents a 2.5x parameter reduction for equivalent or better accuracy within the ViT family.
   - SoViT-150m/14 improved performance from 76.6% (ViT-B/14) to 78.5% under identical compute budgets.
   - **Caveat**: This comparison is ViT-vs-ViT, not ViT-vs-CNN.

2. **T2T-ViT achieves higher accuracy than ResNet with fewer parameters** -- Source: [Tokens-to-Token ViT (ICCV 2021)](https://openaccess.thecvf.com/content/ICCV2021/papers/Yuan_Tokens-to-Token_ViT_Training_Vision_Transformers_From_Scratch_on_ImageNet_ICCV_2021_paper.pdf) (Confidence: MEDIUM)
   - T2T-ViT with ~21.5M parameters achieves 83.3% top-1 accuracy on ImageNet.
   - ResNet-50 with 25.5M parameters achieves 76-79% top-1 accuracy.
   - This suggests T2T-ViT is more parameter-efficient than the original ResNet-50.
   - **Caveat**: ResNet-50 is a 2015 architecture; more modern CNNs close this gap significantly.

3. **ViTs outperform CNNs by 4x in computational efficiency at very large scale** -- Source: [Vision Transformer: A New Era in Image Recognition (Viso.ai)](https://viso.ai/deep-learning/vision-transformer-vit/) (Confidence: MEDIUM)
   - The original ViT paper claims ViT exhibits extraordinary performance when trained on enough data, reaching similar SOTA accuracy with 4x fewer computational resources.
   - ViT-Large outperformed ResNet-152, achieving 88.55% vs 87.8% accuracy.
   - **Caveat**: This 4x efficiency claim is specific to the large-scale pretraining regime (JFT-300M), not training from scratch.

### Contradicting Evidence

1. **EfficientNetV2 is dramatically more parameter-efficient than ViT** -- Source: [EfficientNetV2: Faster, Smaller, Higher Accuracy (Tan & Le, ICML 2021)](https://medium.com/data-science/efficientnetv2-faster-smaller-and-higher-accuracy-than-vision-transformers-98e23587bf04) (Confidence: HIGH)
   - EfficientNetV2-S: 21.5M parameters, 84.23% ImageNet top-1 accuracy.
   - ViT-B/16: 86M parameters, ~81-83% ImageNet top-1 accuracy (trained from scratch / DeiT regime).
   - EfficientNetV2 achieves **higher accuracy with 4x fewer parameters** than standard ViT-B.
   - This directly contradicts the claim that ViTs are more parameter-efficient.

2. **ConvNeXt matches ViT accuracy with comparable or fewer parameters** -- Source: [ConvNeXt V2 (CVPR 2023)](https://openaccess.thecvf.com/content/CVPR2023/papers/Woo_ConvNeXt_V2_Co-Designing_and_Scaling_ConvNets_With_Masked_Autoencoders_CVPR_2023_paper.pdf) (Confidence: HIGH)
   - ConvNeXt-T: 28.6M parameters, 82.1% accuracy, 853 im/s throughput.
   - ViT-S (DeiT-III): 22.0M parameters, 81.4% accuracy, 1,723 im/s throughput.
   - ConvNeXt V2-Huge (659M params): 88.9% accuracy at 600.7 GFLOPs.
   - MViTV2 transformer (~659M params): 88.8% accuracy at 763.5 GFLOPs.
   - At comparable parameter counts, ConvNeXt achieves equivalent or better accuracy with fewer FLOPs.

3. **GResNet (modified ResNet) matches ViT/ConvNeXt with high efficiency** -- Source: [Vision Transformers are Overrated (Frank Zhu, 2023)](https://frankzliu.com/blog/vision-transformers-are-overrated) (Confidence: MEDIUM)
   - GResNet: 25.7M parameters, 82.0% accuracy, 2,057 im/s on A100.
   - ConvNeXt-T: 28.6M parameters, 82.1% accuracy, 853 im/s.
   - ViT-S (DeiT-III): 22.0M parameters, 81.4% accuracy, 1,723 im/s.
   - A simple modified ResNet achieves competitive accuracy with 2.4x higher throughput than ConvNeXt.

4. **CNNs strongly outperform transformers in low-data fine-tuning** -- Source: [Which Backbone to Use: A Resource-efficient Domain Specific Comparison (2024)](https://arxiv.org/html/2406.05612v1) (Confidence: HIGH)
   - Convolutional models strongly outperform transformers in resource-efficient low-data fine-tuning.
   - Swin transformers underperformed modern CNNs like ConvNeXt despite hierarchical design advantages.
   - Higher ImageNet pretraining accuracy does not translate to better downstream fine-tuning efficiency.

### Contextual Evidence

1. **Google DeepMind finds no strong evidence ViTs outperform ConvNets under fair evaluation** -- Source: [Referenced in Vision Transformers are Overrated](https://frankzliu.com/blog/vision-transformers-are-overrated)
   - A 2023 Google DeepMind study concluded there is no strong evidence that pretrained ViTs outperform pretrained ConvNets when evaluated fairly.
   - This suggests much of the perceived ViT advantage comes from training recipe improvements, not architectural superiority.

2. **Beyond ImageNet Accuracy: ConvNets vs Transformers differ in many dimensions** -- Source: [ConvNet vs Transformer, Supervised vs CLIP (ICLR 2024)](https://arxiv.org/html/2311.09215v2)
   - Although selected models have similar ImageNet accuracies and compute requirements, they differ substantially in calibration, transferability, and feature invariance.
   - Supervised ConvNeXt is better calibrated than supervised ViT.
   - ConvNeXt outperforms ViT on synthetic data robustness (PUG-ImageNet).
   - Parameter efficiency alone is an incomplete metric for comparing architectures.

## Multi-Dimensional Analysis

### Scale Dependence

The answer to the claim is **strongly scale-dependent**:

| Scale Regime | More Parameter-Efficient? | Evidence |
|---|---|---|
| Small (<30M params) | **CNNs win** | EfficientNetV2-S (21.5M, 84.2%) vs ViT-S (22M, 81.4%) |
| Medium (30M-100M params) | **Roughly tied** | ConvNeXt-B and ViT-B achieve similar accuracy at similar parameter counts |
| Large (100M-1B params) | **Depends on pretraining data** | With JFT-300M, ViT scales better; without it, ConvNeXt V2 matches |
| Very Large (>1B params) | **ViTs may win** | SoViT shape-optimization shows ViTs scale more predictably at extreme scale |

At the small-to-medium scale where most practitioners operate, CNNs are clearly more parameter-efficient. ViTs begin to show advantages only at very large scales with massive pretraining datasets.

### Task Dependence

| Task | More Parameter-Efficient? | Notes |
|---|---|---|
| ImageNet classification | CNNs (small/medium scale) | EfficientNetV2, ConvNeXt dominate at practical sizes |
| Object detection | Mixed | Swin Transformer competitive but not clearly more efficient |
| Medical imaging | CNNs | Systematic review (PMC 2024) shows CNNs often preferred for limited medical datasets |
| Low-data fine-tuning | CNNs strongly | Convolutional inductive biases provide better data efficiency |
| Large-scale pretraining + transfer | ViTs | ViTs leverage massive pretraining better per parameter |

### Architecture Variants

Not all ViTs and CNNs are created equal. The comparison depends heavily on which variants are being compared:

**Parameter-efficient ViT variants**: T2T-ViT, DeiT, SoViT, Swin Transformer -- these close the gap with CNNs through architectural innovations that incorporate some convolutional inductive biases.

**Parameter-efficient CNN variants**: EfficientNetV2, ConvNeXt V2, GResNet -- these modernized CNNs adopt transformer-inspired training recipes and achieve competitive performance.

**The convergence trend**: Modern architectures are converging. ConvNeXt adopts transformer-like design choices (larger kernels, LayerNorm, GELU), while efficient ViTs adopt CNN-like inductive biases (local attention, hierarchical structure). This makes the ViT-vs-CNN distinction increasingly blurred.

## Synthesis

The evidence presents a nuanced picture that **largely contradicts** the blanket claim:

1. **At practical scales (20-100M parameters), modern CNNs are more parameter-efficient.** EfficientNetV2-S achieves 84.2% accuracy with 21.5M parameters, while ViT-B requires 86M parameters for comparable or lower accuracy. ConvNeXt-T (28.6M) achieves 82.1% -- matching ViT models of similar or larger size.

2. **ViTs require massive pretraining data to become competitive.** Without pretraining on datasets like JFT-300M (300 million images) or LAION, ViTs underperform CNNs at equivalent parameter counts. The original ViT paper itself acknowledged this limitation.

3. **At very large scales with abundant data, ViTs show better scaling behavior.** The SoViT work demonstrates that shape-optimized ViTs can match models 2.5x their size, and ViTs benefit disproportionately from increased data and compute. This is the one regime where the claim has merit.

4. **Modern CNNs have narrowed the gap.** ConvNeXt V2, EfficientNetV2, and other modernized CNNs have adopted training recipes and design patterns from the transformer literature, achieving competitive performance while retaining the parameter efficiency of convolutional architectures.

5. **The distinction is becoming less meaningful.** The most efficient modern architectures (e.g., EfficientFormer, MobileViT, ConvNeXt) blur the boundary between CNNs and transformers, incorporating elements of both.

## Conclusion

**Verdict: PARTIALLY SUPPORTED (Confidence: 35%)**

The claim that "Vision Transformers are more parameter-efficient than CNNs" is **not supported as a general statement**. At small-to-medium scales and under standard training conditions, modern CNNs (EfficientNetV2, ConvNeXt) are demonstrably more parameter-efficient than ViTs, achieving higher accuracy with 2-4x fewer parameters.

The claim holds partially true only under specific conditions:
- Very large model scales (>500M parameters)
- Pretraining on massive datasets (>100M images)
- When comparing against older CNN architectures (ResNet-50 vintage 2015) rather than modern CNNs

The low confidence score (35%) reflects that while there exists a narrow regime where ViTs show parameter scaling advantages, the vast majority of practical use cases favor CNN parameter efficiency. Furthermore, the rapid convergence of architectural paradigms (CNNs adopting transformer ideas and vice versa) makes the binary comparison increasingly outdated.

**Key caveat**: Parameter efficiency is only one dimension of model comparison. Throughput, latency, memory usage, calibration, robustness, and transferability all matter for real-world deployment, and the ViT-vs-CNN tradeoffs differ across these dimensions.

## References

1. Dosovitskiy, A. et al. "An Image is Worth 16x16 Words: Transformers for Image Recognition at Scale." ICLR 2021. https://arxiv.org/abs/2010.11929
2. Dehghani, M. et al. "Getting ViT in Shape: Scaling Laws for Compute-Optimal Model Design." NeurIPS 2023. https://arxiv.org/abs/2305.13035
3. Yuan, L. et al. "Tokens-to-Token ViT: Training Vision Transformers from Scratch on ImageNet." ICCV 2021. https://arxiv.org/abs/2101.11986
4. Tan, M. & Le, Q. "EfficientNetV2: Smaller Models and Faster Training." ICML 2021. https://arxiv.org/abs/2104.00298
5. Woo, S. et al. "ConvNeXt V2: Co-designing and Scaling ConvNets with Masked Autoencoders." CVPR 2023. https://arxiv.org/abs/2301.00808
6. Goldblum, M. et al. "ConvNet vs Transformer, Supervised vs CLIP: Beyond ImageNet Accuracy." ICLR 2024. https://arxiv.org/abs/2311.09215
7. Benz, P. et al. "Which Backbone to Use: A Resource-efficient Domain Specific Comparison for Computer Vision." 2024. https://arxiv.org/abs/2406.05612
8. Zhu, F. "Vision Transformers are Overrated." 2023. https://frankzliu.com/blog/vision-transformers-are-overrated
9. "Comparison of Vision Transformers and Convolutional Neural Networks in Medical Image Analysis: A Systematic Review." PMC 2024. https://pmc.ncbi.nlm.nih.gov/articles/PMC11393140/
10. "Vision Transformer: A New Era in Image Recognition." Viso.ai. https://viso.ai/deep-learning/vision-transformer-vit/
11. "CNNs vs Vision Transformers in 2025." AICompetence.org. https://aicompetence.org/vision-transformers-vs-cnns/
12. "Comparing Vision Transformers and Convolutional Neural Networks for Image Classification: A Literature Review." Applied Sciences 2023. https://www.mdpi.com/2076-3417/13/9/5521

---
*Report generated: 2026-03-09 | Method: Multi-source web evidence gathering and synthesis | Tool: UniScientist-Claude /verify-claim*
