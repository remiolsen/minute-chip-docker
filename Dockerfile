FROM continuumio/miniconda3
LABEL maintainer="Remi-Andre Olsen (@remiolsen)" \
      description="Docker image for Minute pipeline"

RUN wget https://github.com/elsasserlab/minute/archive/refs/tags/v0.12.1.tar.gz && \
tar xfvz v0.12.1.tar.gz && rm v0.12.1.tar.gz && cd minute-0.12.1 && \
conda env create -n minute -f environment.yml && conda activate minute && pip install .

ENV PATH="/opt/conda/envs/minute/bin:${PATH}"
RUN apt-get clean && rm -rf /var/lib/apt/lists/*
