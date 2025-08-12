# HGAPP v1.0.1 — Singularity Container

This repository provides:
- `hgapp-v1.0.1.sif` — prebuilt Singularity image
- `Singularity` — definition file used to build the image
- `singularity_tmp-V0.3.sh` — helper script to prepare files for inclusion in the image

## Requirements
- [Singularity](https://sylabs.io/singularity/) or [Apptainer](https://apptainer.org/) installed
- Input data and any required databases available on the host

---

## 1. Download or build the image

### Option A — Use the prebuilt image
Download `hgapp-v1.0.1.sif` from the [Releases](../../releases) page or from this repository.

### Option B — Build from definition file
```bash
sudo singularity build hgapp-v1.0.1.sif Singularity
```

---

## 2. Prepare files for the container
If you need to rebuild or update the image contents, use the helper script:

```bash
bash singularity_tmp-V0.3.sh
```

This will:
- Copy the frontend, backend, and pipeline source directories (paths set in the script)  
- Exclude files listed in `.singularityignore`  
- Place the result in `./singularity_tmp/`

> **Note:** You must have `.singularityignore` in the same directory as the script.

---

## 3. Run the container
Bind-mount your required host directories (adjust paths to your setup):

```bash
singularity exec   --bind /path/to/input:/input   --bind /path/to/output:/output   --bind /path/to/db:/db   hgapp-v1.0.1.sif   bash /pipeline/run_pipeline.sh
```

Replace `/pipeline/run_pipeline.sh` with the actual entry script or command inside the container if different.

---

## 4. Notes
- Adjust the bind mounts so the container sees the correct input, output, and database folders.
- Output files will appear in your bound output folder.
- The included `Singularity` file allows others to rebuild this image exactly.

---

Maintainer: NLZOH
