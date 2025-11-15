#!/bin/bash

# Dotfiles 설치 스크립트
# 이 스크립트는 dotfiles의 설정 파일들을 홈 디렉토리에 심볼릭 링크로 연결합니다.

set -e

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 현재 디렉토리
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo -e "${GREEN}=== Dotfiles 설치 시작 ===${NC}"
echo "설치 경로: $DOTFILES_DIR"
echo ""

# 백업 함수
backup_file() {
    local file=$1
    if [ -f "$file" ] || [ -L "$file" ]; then
        local backup="${file}.bak.$(date +%Y%m%d_%H%M%S)"
        echo -e "${YELLOW}백업:${NC} $file → $backup"
        mv "$file" "$backup"
    fi
}

# 심볼릭 링크 생성 함수
create_symlink() {
    local source=$1
    local target=$2

    if [ -e "$target" ] || [ -L "$target" ]; then
        backup_file "$target"
    fi

    echo -e "${GREEN}링크 생성:${NC} $target → $source"
    ln -s "$source" "$target"
}

# Zsh 설정 파일 설치
echo -e "${GREEN}[1/3] Zsh 설정 파일 설치${NC}"
create_symlink "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
create_symlink "$DOTFILES_DIR/zsh/.p10k.zsh" "$HOME/.p10k.zsh"
create_symlink "$DOTFILES_DIR/zsh/.iterm2_shell_integration.zsh" "$HOME/.iterm2_shell_integration.zsh"
echo ""

# 설치 확인
echo -e "${GREEN}[2/3] 설치 확인${NC}"
if [ -L "$HOME/.zshrc" ] && [ -L "$HOME/.p10k.zsh" ] && [ -L "$HOME/.iterm2_shell_integration.zsh" ]; then
    echo -e "${GREEN}✓${NC} 모든 심볼릭 링크가 정상적으로 생성되었습니다"
else
    echo -e "${RED}✗${NC} 일부 심볼릭 링크 생성에 실패했습니다"
    exit 1
fi
echo ""

# 필수 프로그램 확인
echo -e "${GREEN}[3/3] 필수 프로그램 확인${NC}"

check_installation() {
    local name=$1
    local check_command=$2

    if eval "$check_command" > /dev/null 2>&1; then
        echo -e "${GREEN}✓${NC} $name 설치됨"
        return 0
    else
        echo -e "${YELLOW}✗${NC} $name 미설치"
        return 1
    fi
}

check_installation "oh-my-zsh" "[ -d $HOME/.oh-my-zsh ]"
check_installation "Powerlevel10k" "[ -d ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k ]"
check_installation "zsh-syntax-highlighting" "[ -f /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]"

echo ""
echo -e "${GREEN}=== 설치 완료! ===${NC}"
echo ""
echo "다음 명령으로 설정을 적용하세요:"
echo -e "${YELLOW}source ~/.zshrc${NC}"
echo ""
echo "필수 프로그램이 설치되지 않은 경우 README.md를 참고하세요."
