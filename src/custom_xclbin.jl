module SectionType
@enum Type::Int begin
    BITSTREAM = 0
    CLEARING_BITSTREAM = 1
    EMBEDDED_METADATA = 2
    FIRMWARE = 3
    DEBUG_DATA = 4
    SCHED_FIRMWARE = 5
    MEM_TOPOLOGY = 6
    CONNECTIVITY = 7
    IP_LAYOUT = 8
    DEBUG_IP_LAYOUT = 9
    DESIGN_CHECK_POINT = 10
    CLOCK_FREQ_TOPOLOGY = 11
    MCS = 12
    BMC = 13
    BUILD_METADATA = 14
    KEYVALUE_METADATA = 15
    USER_METADATA = 16
    DNA_CERTIFICATE = 17
    PDI = 18
    BITSTREAM_PARTIAL_PDI = 19
    PARTITION_METADATA = 20
    EMULATION_DATA = 21
    SYSTEM_METADATA = 22
    SOFT_KERNEL = 23
    ASK_FLASH = 24
    AIE_METADATA = 25
    ASK_GROUP_TOPOLOGY = 26
    ASK_GROUP_CONNECTIVITY = 27
    SMARTNIC = 28
    AIE_RESOURCES = 29
    OVERLAY = 30
    VENDER_METADATA = 31
    AIE_PARTITION = 32
    IP_METADATA = 33
end

end # SectionType

function get_meta(data)
    start_meta = last(findfirst("XCLBIN_MIRROR_DATA_START", data)) + 1
    end_meta = first(findfirst("XCLBIN_MIRROR_DATA_END", data)) - 1
    # Parsed lazily, because the key "section_header" is repeated for every section and
    # `JSON.parse` would only keep the last one.
    JSON.lazy(data[start_meta:end_meta])
end

"""
$(TYPEDSIGNATURES)

Get the specified raw section from the bitstream file `xclbin_path`.
"""
function get_section_string(xclbin_path::String, type::SectionType.Type)
    data = read(xclbin_path, String)
    meta = get_meta(data)
    # `foreach` visits every copy of a repeated key
    headers = JSON.LazyValue[]
    foreach(meta) do (k, v)
        k == "section_header" && push!(headers, v)
        return nothing
    end
    for v in headers
        header = JSON.parse(v)
        if parse(Int, header["Kind"]) == Int(type)
            offset = parse(Int, header["Offset"])
            size = parse(Int, header["Size"])
            return data[offset+1:offset+size]
        end
    end
    return nothing
end

"""
$(TYPEDSIGNATURES)

Get information about contained kernels, instances, arguments and their register offsets as a vector of `JSON.Object`s.
"""
function get_kernel_info(xclbin_path::String)
    data = JSON.parse(get_section_string(xclbin_path, SectionType.BUILD_METADATA))
    data["build_metadata"]["xclbin"]["user_regions"][1]["kernels"]
end

"""
$(TYPEDSIGNATURES)

Get information about resource utilization and connectivity as a vector of `JSON.Object`s.
"""
function get_system_info(xclbin_path::String)
    data = JSON.parse(get_section_string(xclbin_path, SectionType.SYSTEM_METADATA))
    data["system_diagram_metadata"]["xclbin"]["user_regions"]
end