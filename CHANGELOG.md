# Changelog

## Unreleased

## v0.3.0

- Replace LazyJSON.jl with JSON.jl 1.x. Device reports and `get_kernel_info`/`get_system_info`
  now return `JSON.Object`s and `Vector{Any}`s instead of LazyJSON types
- Require PrettyTables.jl 3.1 instead of 2. The printed tables look the same as before
- Require Julia 1.10, as PrettyTables.jl 3 does

## v0.2.3

- Fixes in xrt_cxxwrap for XRT +2.20 and Windows
- Support Julia >= v1.12
- Fixes BO allocation in tests failing
- Load the prebuilt `libxrtwrap` from `xrt_cxxwrap_jll` instead of compiling it on
  installation. A native XRT installation is still supported and takes precedence: select
  it with `XRT.use_native_xrt(path)` or by setting `XILINX_XRT`. `Pkg.build("XRT")` then
  compiles `libxrtwrap` against it as before
- Support XRT >= 2.19, whose command-line tool is `xrt-smi` rather than `xbutil`
- Tolerate devices that do not report a BDF or name, such as an NPU
- Wrap the AIE launch path: `register_xclbin`, `xrt::hw_context`, constructing a `Kernel`
  by name on a context, and passing a buffer object to `set_arg!` directly. `hw_context`
  registers an xclbin and opens a context on it. Needs XRT >= 2.15; on 2.14 these throw
  rather than being unavailable

## v0.2.2

- Add typecasts to the stream_fpga example
- Add check for UUID in `load_xclbin!`

## v0.2.1

- Set depth argument to integer for Documenter.jl < v1.0.0

## v0.2.0

- Add switching between XRT versions
    - Add conditional compiling to xrtwrap.cpp
- Improve detection of native XRT installation
- Add Message APIs
- Add Configuration APIs
- Add Custom IP APIs
- Add Xclbin API data type
    - Add visualize_streams function
- Add device detection
    - Support Info APIs
    - Add XilinxDevice type
- Add tabular prints for devices and Xclbin files
- Add global state type
- Move enums to submodules
- Add directional BOArrays and wrapper types
- Import @prepare_bitstream macro
    - Add type annotations
    - Support direct cu execution
    - Support directional BOArrays
- Add @sync_buffers macro
- Add @prepare_run macro
- Add xbutil/xclbinutil support
- Reexport ArrayAllocators.jl
- Add unit- and integration tests
- Add benchmarks for C/C++/Rust/Python/Julia
- Update docs

## v0.1.4

- Fix order of BO arguments in BOArray constructor which lead to allocation errors
- Convert prepare_bitstream function to macro and fix signature generation
- Minor changes in method names (adding ! to some methods because they change their input parameters)
- Move wrapped API to XRTWrap submodule to support easier extension of core functionality
- Use CMake module instead of OS cmake, full CMake workflow including install, add uuid link library

## v0.1.3

- Add Libuuid_jll as dependency to not require uuid to be installed on host system

## v0.1.2

- Add ! to the names of generated functions of prepare_bitstream

## v0.1.1

- Provide build-in XRT libraries using BinaryBuilder.jl

## v0.1.0

- Initial version
