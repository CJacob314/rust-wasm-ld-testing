RUSTC = rustc
WASM_LD = wasm-ld
WASM_LD_FLAGS = -L/usr/share/wasi-sysroot/lib/wasm32-wasi -lc
RUSTC_OPT_FLAGS = -Copt-level=3	
WASM_RUNNER = wasmtime
.PHONY: clean run

# Chose wasip2 for the component model support, which seems like it might be useful for wasm linking?
RUSTC_WASM_FLAGS = --target=wasm32-wasip2

linked.wasm: callee.wasm caller.wasm
	$(WASM_LD) $(WASM_LD_FLAGS) $^ -o $@

# Produces callee.wasm as a WASM component (per WASI2). See `file`'s printout that callee.wasm is version "0x1000d"
callee.wasm: callee.rs
	$(RUSTC) $(RUSTC_OPT_FLAGS) $(RUSTC_WASM_FLAGS) --crate-type=staticlib -o $@ $^

caller.wasm: caller.rs
	$(RUSTC) $(RUSTC_OPT_FLAGS) $(RUSTC_WASM_FLAGS) -Clink-arg=--allow-undefined --crate-type=staticlib -C relocation-model=pic -o $@ $^
	
run: | linked.wasm
	$(WASM_RUNNER) $|

clean:
	$(RM) *.wasm *.o
