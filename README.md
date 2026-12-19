# homebrew-kerrtracecpp2

Homebrew tap for [KerrTraceCpp2](https://github.com/ImanetorX98/KerrTraceCpp2),
a relativistic ray tracer for Kerr black holes, white holes and wormholes
(CPU, Metal, CUDA).

```bash
brew install imanetorx98/kerrtracecpp2/kerrtracecpp2
# or: brew tap imanetorx98/kerrtracecpp2 && brew install kerrtracecpp2
kerr_tracer --a 0.9 --theta 80          # PNG in the current directory
brew upgrade kerrtracecpp2              # newer versions
```

On macOS the formula builds the Metal version; on Linux the CPU one.
