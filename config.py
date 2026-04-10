import torch

# File locations
DATA_PATH = "data/input.txt"
CHECKPOINT_DIR = "checkpoints"
CHECKPOINT_PATH = f"{CHECKPOINT_DIR}/model.pt"

# Training setup
BATCH_SIZE = 32
BLOCK_SIZE = 64          # how many characters/tokens the model looks at at once
MAX_ITERS = 3000
EVAL_INTERVAL = 300
EVAL_ITERS = 100
LEARNING_RATE = 3e-4

# Model size / structure
N_EMBD = 128             # embedding size
N_HEAD = 4               # attention heads
N_LAYER = 4              # transformer blocks
DROPOUT = 0.2

# Pick device depending on what is available
if torch.cuda.is_available():
    DEVICE = "cuda"      # NVIDIA GPU
elif torch.backends.mps.is_available():
    DEVICE = "mps"       # Apple Silicon GPU
else:
    DEVICE = "cpu"       # fallback to CPU

RANDOM_SEED = 1337

# Text generation settings
GENERATE_TOKENS = 200
TEMPERATURE = 1.0
