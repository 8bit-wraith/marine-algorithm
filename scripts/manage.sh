#!/bin/bash
# Marine Algorithm Management Script - Ride the Wave! 🌊
# For when you need to navigate the algorithmic seas with style

set -e

# Colors for our nautical adventure
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# ASCII art because we're fancy
print_banner() {
    echo -e "${CYAN}"
    echo "  __  __            _              "
    echo " |  \/  | __ _ _ __(_)_ __   ___  "
    echo " | |\/| |/ _\` | '__| | '_ \ / _ \ "
    echo " | |  | | (_| | |  | | | | |  __/ "
    echo " |_|  |_|\__,_|_|  |_|_| |_|\___| "
    echo "                                   "
    echo "  Universal Salience Detector v1.0"
    echo -e "${NC}"
}

# Non-interactive mode flag
INTERACTIVE=true
if [[ "$1" == "--non-interactive" ]] || [[ "$1" == "-n" ]]; then
    INTERACTIVE=false
    shift
fi

# Function to handle prompts
prompt() {
    if [ "$INTERACTIVE" = true ]; then
        read -p "$1 (y/n): " -n 1 -r
        echo
        [[ $REPLY =~ ^[Yy]$ ]]
    else
        return 0
    fi
}

# Build the LaTeX document
build() {
    echo -e "${BLUE}🔨 Building the Marine Algorithm paper...${NC}"
    
    if ! command -v pdflatex &> /dev/null; then
        echo -e "${YELLOW}⚠️  pdflatex not found.${NC}"
        echo -e "${YELLOW}To install on Arch/CachyOS: sudo pacman -S texlive-core texlive-latexextra${NC}"
        echo -e "${RED}❌ Cannot proceed without LaTeX. Please install it first.${NC}"
        return 1
    fi
    
    cd ..
    pdflatex -interaction=nonstopmode marine.tex || {
        echo -e "${RED}❌ First pass failed, but that's normal for LaTeX...${NC}"
    }
    
    # Second pass for references
    pdflatex -interaction=nonstopmode marine.tex || {
        echo -e "${RED}❌ Build failed! Check the log for details.${NC}"
        return 1
    }
    
    echo -e "${GREEN}✅ Paper built successfully! PDF: marine.pdf${NC}"
}

# Clean build artifacts
clean() {
    echo -e "${BLUE}🧹 Cleaning up the mess...${NC}"
    cd ..
    rm -f *.aux *.log *.out *.toc *.bbl *.blg *.nav *.snm *.vrb
    echo -e "${GREEN}✅ All clean! Ready for the next voyage.${NC}"
}

# Run tests (placeholder for future implementation)
test() {
    echo -e "${BLUE}🧪 Testing the Marine Algorithm...${NC}"
    echo -e "${YELLOW}⚠️  Tests not yet implemented. Future work includes:${NC}"
    echo "  - Latency tests (O(1) performance)"
    echo "  - Modality tests (audio, vision, haptic)"
    echo "  - Noise rejection tests"
    echo "  - Signal detection validation"
    echo "  - Harmonic analysis tests"
}

# Check status
status() {
    echo -e "${BLUE}📊 Marine Algorithm Status Report${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    
    # Check if PDF exists
    if [ -f "../marine.pdf" ]; then
        echo -e "${GREEN}📄 Paper: Built${NC}"
        ls -lh ../marine.pdf | awk '{print "   Size: " $5 ", Modified: " $6 " " $7 " " $8}'
    else
        echo -e "${YELLOW}📄 Paper: Not built${NC}"
    fi
    
    # Check for LaTeX artifacts
    if ls ../*.aux &> /dev/null; then
        echo -e "${YELLOW}🗑️  Build artifacts present (run 'clean' to remove)${NC}"
    fi
    
    # Git status
    if git rev-parse --git-dir > /dev/null 2>&1; then
        echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo -e "${BLUE}📦 Git Repository Status:${NC}"
        git status --short
    fi
}

# Package for arXiv submission
package() {
    echo -e "${BLUE}📦 Preparing arXiv submission package...${NC}"
    
    # Create arxiv directory
    mkdir -p ../arxiv
    
    # Copy necessary files
    cp ../marine.tex ../arxiv/
    
    # Create a tar.gz file
    cd ../arxiv
    tar -czf marine-arxiv.tar.gz marine.tex
    
    echo -e "${GREEN}✅ arXiv package created: arxiv/marine-arxiv.tar.gz${NC}"
    echo -e "${CYAN}📝 Submission checklist:${NC}"
    echo "  1. Upload marine-arxiv.tar.gz to arXiv"
    echo "  2. Select category: cs.HC (Human-Computer Interaction) or cs.SD (Sound)"
    echo "  3. Add keywords: salience detection, attention, multimodal, signal processing"
    echo "  4. Review and submit!"
}

# Interactive menu
menu() {
    print_banner
    echo -e "${CYAN}What would you like to do?${NC}"
    echo "  1) Build paper (LaTeX → PDF)"
    echo "  2) Clean build artifacts"
    echo "  3) Run tests"
    echo "  4) Check status"
    echo "  5) Package for arXiv"
    echo "  6) Exit"
    
    read -p "Enter your choice [1-6]: " choice
    
    case $choice in
        1) build ;;
        2) clean ;;
        3) test ;;
        4) status ;;
        5) package ;;
        6) echo -e "${BLUE}Fair winds and following seas! ⚓${NC}"; exit 0 ;;
        *) echo -e "${RED}Invalid choice. Try again!${NC}"; menu ;;
    esac
}

# Main execution
main() {
    if [ "$INTERACTIVE" = false ] || [ $# -gt 0 ]; then
        # Non-interactive mode or command specified
        case "${1:-build}" in
            build) build ;;
            clean) clean ;;
            test) test ;;
            status) status ;;
            package) package ;;
            help|--help|-h)
                print_banner
                echo "Usage: $0 [--non-interactive|-n] [command]"
                echo ""
                echo "Commands:"
                echo "  build    - Build the LaTeX document"
                echo "  clean    - Remove build artifacts"
                echo "  test     - Run tests"
                echo "  status   - Show project status"
                echo "  package  - Create arXiv submission package"
                echo "  help     - Show this help message"
                echo ""
                echo "Options:"
                echo "  --non-interactive, -n  - Run without prompts"
                ;;
            *)
                echo -e "${RED}Unknown command: $1${NC}"
                echo "Use '$0 help' for usage information"
                exit 1
                ;;
        esac
    else
        # Interactive mode
        while true; do
            menu
            echo
            if prompt "Continue?"; then
                continue
            else
                echo -e "${BLUE}Fair winds and following seas! ⚓${NC}"
                break
            fi
        done
    fi
}

# Set up bash completion (save this to ~/.bash_completion.d/manage.sh)
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
else
    # Being sourced for completion
    _manage_completion() {
        local cur="${COMP_WORDS[COMP_CWORD]}"
        local commands="build clean test status package help"
        COMPREPLY=($(compgen -W "${commands}" -- ${cur}))
    }
    complete -F _manage_completion manage.sh
fi