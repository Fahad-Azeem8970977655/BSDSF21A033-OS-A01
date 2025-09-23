# REPORT.md – BSDSF21A033-OS-A01
**Name:** Fahad Azeem  
**Roll No:** BSDSF21A033  

---

## Feature 1: Project Scaffolding and Version Control
- **Linking Rule**: The rule `$(TARGET): $(OBJECTS)` means the final program depends on object files. When objects change, the target is rebuilt.  
- **Git Workflow**: Created repo, cloned locally, added structure, committed, and pushed.  
- **Deliverable**: Repo with correct structure.  

---

## Feature 2: Multi-file Project using Make
- **Linking Rule**: `$(TARGET): $(OBJECTS)` links object files directly. Linking against a library would instead use `-L` (library path) and `-l` (library name).  
- **Git Tag**: A tag is a pointer to a specific commit. Annotated tags store extra info (author, message) and are better for releases.  
- **GitHub Release**: Makes project downloadable. Attaching binaries helps users run without compiling.  

---

## Feature 3: Static Library
- **Difference from Feature 2**: Instead of linking `.o` files directly, we archive them into a `.a` file using `ar`.  
- **`ar` Command**: Bundles multiple object files into a static library. `ranlib` creates an index for faster access.  
- **Static Linking Analysis**: With `nm client_static`, functions like `mystrlen` appear inside the executable → proves code was copied into it.  

---

## Feature 4: Dynamic Library
- **-fPIC**: Position-Independent Code allows shared libraries to load anywhere in memory. Required for `.so` files.  
- **File Size Difference**: `client_static` is bigger than `client_dynamic` because static linking copies all code into the exe, while dynamic linking just references `.so`.  
- **LD_LIBRARY_PATH**: Tells the OS loader where to find `.so` files. Needed when our library is not in standard system paths.  

---

## Feature 5: Documentation (Man Pages)
- **Man Page Sections**: `.TH`, `.SH NAME`, `.SH SYNOPSIS`, `.SH DESCRIPTION`, `.SH AUTHOR`.  
- **Install Target**: Copies binary + man page to `/usr/local/bin` and `/usr/local/share/man/man1`.  
- **Test**: After `sudo make install`, `client` runs from anywhere, and `man client` shows documentation.  

---

## Final Notes
- Branches maintained: `multifile-build`, `static-build`, `dynamic-build`, `man-pages`.  
- Tags created: `v0.1.1-multifile`, `v0.2.1-static`, `v0.3.1-dynamic`, `v0.4.1-final`.  
- Releases published on GitHub with required binaries/libraries.  
- Full project demonstrates **modular programming, build automation, static & dynamic linking, documentation, and Git workflow**.  
