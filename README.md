# Broken Memory Inspector with Host Call

This project reproduces the broken run of wasm component model using wrapped `realloc` with host call.

## Environment
- wasmtime v39.0.1
- wasi-sdk v29.0
- wasm-tools v1.243.0
- wit-bindgen v0.48.1

or just use the docker image built by ./docker/Dockerfile

## Project layout

folder | description
-----|-------
guest | C++-written wasm component
host-rs | Rust-written embedded wasmtime host, exposing a `inspect` api to called by guest's `__wrap_realloc`

## Reproduction
```bash
make run
```

Error output as
```bash
Error: call

Caused by:
    0: error while executing at wasm backtrace:
           0:   0x1e58 - greeter.wasm!sammyne_hellohost_api_inspect
           1:    0xe28 - greeter.wasm!inspect(void*, bool)
           2:    0xf49 - greeter.wasm!__wrap_realloc
           3:   0x1d40 - greeter.wasm!cabi_realloc
       note: using the `WASMTIME_BACKTRACE_DETAILS=1` environment variable may show more debugging information
    1: wasm trap: cannot leave component instance
make: *** [Makefile:13: run] Error 1
```

## References
- [How to wrap functions with the `--wrap` option correctly?](https://stackoverflow.com/a/46446749/10878967)
- https://sourceware.org/binutils/docs/ld/Options.html#index-g_t_002d_002dwrap
- https://component-model.bytecodealliance.org/language-support/c.html

