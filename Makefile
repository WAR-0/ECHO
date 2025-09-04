# ECHO Project Makefile

.PHONY: help setup init-project init-worktrees test run clean

help:
	@echo "ECHO Project Commands:"
	@echo "  make setup          - Complete project setup"
	@echo "  make init-project   - Initialize project structure"
	@echo "  make init-worktrees - Create git worktrees"
	@echo "  make test          - Run tests"
	@echo "  make run           - Run ECHO system"
	@echo "  make clean         - Clean temporary files"

setup: init-project init-worktrees
	@echo "Installing Python dependencies..."
	pip install -r requirements.txt
	@echo "Setup complete!"

init-project:
	@echo "Initializing project structure..."
	chmod +x scripts/init_project.sh
	./scripts/init_project.sh

init-worktrees:
	@echo "Creating development worktrees..."
	chmod +x scripts/init_worktrees.sh
	./scripts/init_worktrees.sh

test:
	@echo "Running tests..."
	python -m pytest tests/ -v

run:
	@echo "Starting ECHO..."
	python echo.py

clean:
	@echo "Cleaning temporary files..."
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
	find . -type f -name "*.log" -delete
	@echo "Clean complete"

# Development helpers
dev-model:
	cd ../ECHO-model-fork && pwd

dev-memory:
	cd ../ECHO-memory-system && pwd

dev-sensory:
	cd ../ECHO-sensory-io && pwd

dev-consciousness:
	cd ../ECHO-consciousness && pwd
