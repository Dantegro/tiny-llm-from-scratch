# Development Guide

## Python Environment

This project uses the virtual environment on the external drive through `./use-external-tool.sh`.

One thing to keep in mind is that this does **not** happen automatically when you open a new terminal. You need to run commands through the wrapper each time you start a fresh terminal session, especially before using Python, `pip`, or any project-related tools.

## Recommended Workflow

When you open a new terminal in the project folder, use the wrapper for your commands, for example:

```bash
./use-external-tool.sh python --version
./use-external-tool.sh pip --version
./use-external-tool.sh python train.py
./use-external-tool.sh pip install -r requirements.txt
```
