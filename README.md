# Dotfiles

개인 개발 환경 설정 파일 백업 저장소

## 📦 포함된 설정

### Zsh 설정
- `.zshrc` - oh-my-zsh 기반 zsh 설정
- `.p10k.zsh` - Powerlevel10k 테마 설정
- `.iterm2_shell_integration.zsh` - iTerm2 shell integration

## 🔧 필수 설치 항목

새로운 시스템에서 dotfiles를 사용하기 전에 다음 항목들을 설치해야 합니다:

### 1. Oh My Zsh
```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

### 2. Powerlevel10k 테마
```bash
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
```

### 3. Zsh Syntax Highlighting (Homebrew)
```bash
brew install zsh-syntax-highlighting
```

## 📥 설치 방법

### 자동 설치 (권장)
```bash
cd ~/dotfiles
./install.sh
```

### 수동 설치
```bash
# 1. 저장소 클론
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles

# 2. 기존 파일 백업 (이미 있는 경우)
mv ~/.zshrc ~/.zshrc.bak
mv ~/.p10k.zsh ~/.p10k.zsh.bak
mv ~/.iterm2_shell_integration.zsh ~/.iterm2_shell_integration.zsh.bak

# 3. 심볼릭 링크 생성
ln -s ~/dotfiles/zsh/.zshrc ~/.zshrc
ln -s ~/dotfiles/zsh/.p10k.zsh ~/.p10k.zsh
ln -s ~/dotfiles/zsh/.iterm2_shell_integration.zsh ~/.iterm2_shell_integration.zsh

# 4. 설정 적용
source ~/.zshrc
```

## 🔄 업데이트

설정 파일을 수정한 후:
```bash
cd ~/dotfiles
git add .
git commit -m "Update configuration"
git push
```

## 📝 파일 구조

```
dotfiles/
├── README.md
├── .gitignore
├── install.sh
└── zsh/
    ├── .zshrc
    ├── .p10k.zsh
    └── .iterm2_shell_integration.zsh
```

## ⚙️ 설정 내용

### Zsh
- 테마: Powerlevel10k
- 플러그인: git
- Alias: python → python3, pip → pip3
- Docker completions 활성화
- Syntax highlighting 활성화

## 🔙 복원 방법

백업 파일로 복원하려면:
```bash
rm ~/.zshrc ~/.p10k.zsh ~/.iterm2_shell_integration.zsh
mv ~/.zshrc.bak ~/.zshrc
mv ~/.p10k.zsh.bak ~/.p10k.zsh
mv ~/.iterm2_shell_integration.zsh.bak ~/.iterm2_shell_integration.zsh
```

## 📌 참고사항

- 설정 파일은 심볼릭 링크로 연결되어 있어 dotfiles에서 수정하면 즉시 적용됩니다
- `.zsh_history` 같은 민감한 파일은 `.gitignore`에 포함되어 백업되지 않습니다
- 새 시스템에서는 필수 설치 항목들을 먼저 설치해야 합니다
