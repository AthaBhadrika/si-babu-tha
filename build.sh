#!/bin/bash
echo "📦 Compiling SI THA ke single binary..."

# Cek dependencies
command -v node >/dev/null 2>&1 || { echo "Node.js required!"; exit 1; }

# Install pkg globally
npm install -g pkg 2>/dev/null || npm install --save-dev pkg

# Compile
npx pkg . --targets node18-linux-arm64 --output bin/sitha

if [ -f bin/sitha ]; then
    chmod +x bin/sitha
    echo "✅ Single binary created: bin/sitha"
    echo "   Size: $(du -h bin/sitha | cut -f1)"
    echo "   Run: ./bin/sitha"
else
    echo "❌ Compilation failed"
fi
