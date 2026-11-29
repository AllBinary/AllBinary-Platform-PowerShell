# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux

class CpuInfo : JObject {
    [object] $name = $null
    static [object] $PROCESSOR = $null
    static [object] $VENDORID = $null
    static [object] $CPUFAMILY = $null
    static [object] $MODEL = $null
    static [object] $MODELNAME = $null
    static [object] $STEPPING = $null
    static [object] $CPUMHZ = $null
    static [object] $CACHESIZE = $null
    static [object] $FDIVBUG = $null
    static [object] $HLTBUG = $null
    static [object] $F00FBUG = $null
    static [object] $COMABUG = $null
    static [object] $FPU = $null
    static [object] $FPUEXCEPTION = $null
    static [object] $CPUIDLEVEL = $null
    static [object] $WP = $null
    static [object] $FLAGS = $null
    static [object] $BOGOMIPS = $null

    static CpuInfo() {
        [CpuInfo]::PROCESSOR = [CpuInfo]::new().jinit_CpuInfo_1('processor')
        [CpuInfo]::VENDORID = [CpuInfo]::new().jinit_CpuInfo_1('vendor_id')
        [CpuInfo]::CPUFAMILY = [CpuInfo]::new().jinit_CpuInfo_1('cpu family')
        [CpuInfo]::MODEL = [CpuInfo]::new().jinit_CpuInfo_1('model')
        [CpuInfo]::MODELNAME = [CpuInfo]::new().jinit_CpuInfo_1('model name')
        [CpuInfo]::STEPPING = [CpuInfo]::new().jinit_CpuInfo_1('stepping')
        [CpuInfo]::CPUMHZ = [CpuInfo]::new().jinit_CpuInfo_1('cpu MHz')
        [CpuInfo]::CACHESIZE = [CpuInfo]::new().jinit_CpuInfo_1('cache size')
        [CpuInfo]::FDIVBUG = [CpuInfo]::new().jinit_CpuInfo_1('fdiv_bug')
        [CpuInfo]::HLTBUG = [CpuInfo]::new().jinit_CpuInfo_1('hlt_bug')
        [CpuInfo]::F00FBUG = [CpuInfo]::new().jinit_CpuInfo_1('f00f_bug')
        [CpuInfo]::COMABUG = [CpuInfo]::new().jinit_CpuInfo_1('coma_bug')
        [CpuInfo]::FPU = [CpuInfo]::new().jinit_CpuInfo_1('fpu')
        [CpuInfo]::FPUEXCEPTION = [CpuInfo]::new().jinit_CpuInfo_1('fpu_exception')
        [CpuInfo]::CPUIDLEVEL = [CpuInfo]::new().jinit_CpuInfo_1('cache size')
        [CpuInfo]::WP = [CpuInfo]::new().jinit_CpuInfo_1('yes')
        [CpuInfo]::FLAGS = [CpuInfo]::new().jinit_CpuInfo_1('flags')
        [CpuInfo]::BOGOMIPS = [CpuInfo]::new().jinit_CpuInfo_1('bogomips')
    }

    [void] initFields_CpuInfo() {
    }
    [object] jinit_CpuInfo_1($name_l) {
        $this.jinit_JObject_0()
        $this.initFields_CpuInfo()
        $this.name = $name_l
        return $this
    }
    [object] toString_0() {
        return $this.name
        return $null
    }
}


