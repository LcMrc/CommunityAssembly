# Community Assembly Simulation

This repository contains MATLAB code to simulate **microbial community assembly** using a Gillespie algorithm and to compute the **bimodality coefficient (BC)** and **mean relative abundance (xA)** of abundance fluctuation distributions (AFDs), as well as the **probability of co-occurrence** in microbial communities.

The resulting figures correspond to **Figures 2A, 2B, 2C, 2D, and 2E** of the following paper:

> **L. Marrec & C. Bank**, *Drivers of diversity within and between microbial communities during stochastic assembly*, *Journal of the Royal Society Interface*, in revision (2024).  
> BioRxiv preprint: [doi:10.1101/2024.11.19.624346](https://doi.org/10.1101/2024.11.19.624346)

If you find this code useful, **please cite the paper above**.

---

## Repository Structure

| File | Type | Description |
|------|------|-------------|
| `simulateAssembly.m` | Function | Implements the **Gillespie algorithm** to simulate the assembly of microbial communities given a set of parameters. |
| `computeBimodalityCoefficient.m` | Function | Computes the **bimodality coefficient (BC)** of simulated abundance fluctuation distributions (AFDs). |
| `computeProbabilities.m` | Function | Computes the **probability of co-occurrence (Pcooc)** of species in simulated microbial communities. |
| `runSimulation.m` | Script (main) | Main script that **sets parameter values**, runs simulations, computes BC, xA, and Pcooc, and **plots results**. Produces figures corresponding to the paper. |

---

## Requirements

- **MATLAB R2020a or newer** (older versions may also work, but not guaranteed)
- No additional toolboxes are strictly required, but:
  - *Statistics and Machine Learning Toolbox* is recommended for certain analysis features.

---

## Getting Started

### 1. Clone or download the repository
```bash
git clone https://github.com/yourusername/CommunityAssembly.git
```

### 2. Open MATLAB and set the folder path
```matlab
cd 'path_to_downloaded_folder'
```

### 3. Run the main script
```matlab
runSimulation
```
