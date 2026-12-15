# The mirror data repeats the key "section_header" for every section.
let dir = mktempdir()
    payload1, payload2 = "first section", "second section"
    meta = """{"header":{"Magic":"xclbin2"},""" *
           """"section_header":{"Kind":"6","Offset":"0x0","Size":"$(length(payload1))"},""" *
           """"section_header":{"Kind":"14","Offset":"$(length(payload1))","Size":"$(length(payload2))"}}"""
    path = joinpath(dir, "fake.xclbin")
    write(path, payload1 * payload2 * "XCLBIN_MIRROR_DATA_START" * meta * "XCLBIN_MIRROR_DATA_END")

    @test XRT.get_section_string(path, XRT.SectionType.MEM_TOPOLOGY) == payload1
    @test XRT.get_section_string(path, XRT.SectionType.BUILD_METADATA) == payload2
    @test XRT.get_section_string(path, XRT.SectionType.IP_LAYOUT) === nothing
end
