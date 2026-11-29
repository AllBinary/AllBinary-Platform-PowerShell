# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux

class Cpu : JObject {
    static [string] $jinterfaces = ' CpuInterface HardwareComponentInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $CPUFILE = $null
    [object] $cpuHashMap = $null

    [void] initFields_Cpu() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.CPUFILE = '/proc/cpuinfo'
    }
    [object] jinit_Cpu_1($filePath) {
        $this.jinit_JObject_0()
        $this.initFields_Cpu()
        $this.init_1($filePath)
        return $this
    }
    [object] jinit_Cpu_0() {
        $this.jinit_JObject_0()
        $this.initFields_Cpu()
        $this.init_1($this.CPUFILE)
        return $this
    }
    [void] init_1($filePath) {
        $lineNumberReader = $null
        try {
            $this.init_2($lineNumberReader, $filePath)
        } catch {
            $jcaughtN89120 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN89120, [Exception])) {
                $e = $jcaughtN89120
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OS)) {
                $this.logUtil.put_4([StringMaker]::new().jinit_StringMaker_0().append_1('Cpu Data: ').append_1($this.toString_0()).toString_0(), $this, $this.commonStrings.CONSTRUCTOR, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN89120
            }
        }
    }
    [void] init_2($lineNumberReader, $filePath) {
        try {
            $fileReader = [FileReader]::new().jinit_FileReader_1($filePath)
            $lineNumberReader = [LineNumberReader]::new().jinit_LineNumberReader_1($fileReader)
            $this.cpuHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            if (([JR]::isNull($lineNumberReader))) {
                $fileVector = [SubDirectory]::getInstance_0().search_2($filePath, [AbFile]::createAbFile_1([FilePathData]::getInstance_0().PATH_START))
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().OS)) {
                    $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Cpu File BasicArrayList Size: ').appendint_1($fileVector.size_0()).toString_0(), $this, $this.commonStrings.CONSTRUCTOR)
                }
                if ((-not $fileVector.isEmpty_0())) {
                    $file = $fileVector.get_1(0)
                    $lineNumberReader = [LineNumberReader]::new().jinit_LineNumberReader_1([FileReader]::new().jinit_FileReader_1($file.getPath_0()))
                }
            }
            if ((-not [JR]::isNull($lineNumberReader))) {
                $nextLine = $lineNumberReader.readLine_0()
                while ((-not [JR]::isNull($nextLine))) {
                    $index = $nextLine.indexOf_1(58)
                    if (($index -ge 0)) {
                        $key = $nextLine.substring_2(0, $index)
                        $valueIndex = [JR]::i32($index + 1)
                        $value = $nextLine.substring_2($valueIndex, $nextLine.length_0())
                        if (($key.indexOf_1([CpuInfo]::PROCESSOR.toString_0()) -ge 0)) {
                            $this.cpuHashMap.put_2([CpuInfo]::PROCESSOR, $value)
                        }
                        if (($key.indexOf_1([CpuInfo]::VENDORID.toString_0()) -ge 0)) {
                            $this.cpuHashMap.put_2([CpuInfo]::VENDORID, $value)
                        }
                        if (($key.indexOf_1([CpuInfo]::CPUFAMILY.toString_0()) -ge 0)) {
                            $this.cpuHashMap.put_2([CpuInfo]::CPUFAMILY, $value)
                        }
                        if (($key.indexOf_1([CpuInfo]::MODEL.toString_0()) -ge 0)) {
                            $this.cpuHashMap.put_2([CpuInfo]::MODEL, $value)
                        }
                        if (($key.indexOf_1([CpuInfo]::MODELNAME.toString_0()) -ge 0)) {
                            $this.cpuHashMap.put_2([CpuInfo]::MODELNAME, $value)
                        }
                        if (($key.indexOf_1([CpuInfo]::STEPPING.toString_0()) -ge 0)) {
                            $this.cpuHashMap.put_2([CpuInfo]::STEPPING, $value)
                        }
                        if (($key.indexOf_1([CpuInfo]::CPUMHZ.toString_0()) -ge 0)) {
                            $this.cpuHashMap.put_2([CpuInfo]::CPUMHZ, $value)
                        }
                        if (($key.indexOf_1([CpuInfo]::CACHESIZE.toString_0()) -ge 0)) {
                            $this.cpuHashMap.put_2([CpuInfo]::CACHESIZE, $value)
                        }
                    }
                    $nextLine = $lineNumberReader.readLine_0()
                }
            }
        } finally {
            if ((-not [JR]::isNull($lineNumberReader))) {
                $lineNumberReader.close_0()
            }
        }
    }
    [object] getProcessor_0() {
        return $this.cpuHashMap.get_1([CpuInfo]::PROCESSOR)
        return $null
    }
    [object] getVendorId_0() {
        return $this.cpuHashMap.get_1([CpuInfo]::VENDORID)
        return $null
    }
    [object] getCpuFamily_0() {
        return $this.cpuHashMap.get_1([CpuInfo]::CPUFAMILY)
        return $null
    }
    [object] getModel_0() {
        return $this.cpuHashMap.get_1([CpuInfo]::MODEL)
        return $null
    }
    [object] getModelName_0() {
        return $this.cpuHashMap.get_1([CpuInfo]::MODELNAME)
        return $null
    }
    [object] getStepping_0() {
        return $this.cpuHashMap.get_1([CpuInfo]::STEPPING)
        return $null
    }
    [object] getCpuSpeed_0() {
        return $this.cpuHashMap.get_1([CpuInfo]::CPUMHZ)
        return $null
    }
    [object] getCacheSize_0() {
        return $this.cpuHashMap.get_1([CpuInfo]::CACHESIZE)
        return $null
    }
    [object] compareTo_1([object]$cpuInterface) {
        return $true
        return $null
    }
    [object] compareTo_1([object]$componentInterface) {
        return $true
        return $null
    }
    [object] toString_0() {
        $commonLabels = [CommonLabels]::getInstance_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $stringMaker.append_1([CpuInfo]::PROCESSOR.toString_0()).append_1($commonLabels.COLON_SEP).append_1($this.getProcessor_0())
        $stringMaker.append_1($commonSeps.NEW_LINE)
        $stringMaker.append_1([CpuInfo]::VENDORID.toString_0()).append_1($commonLabels.COLON_SEP).append_1($this.getVendorId_0())
        $stringMaker.append_1($commonSeps.NEW_LINE)
        $stringMaker.append_1([CpuInfo]::CPUFAMILY.toString_0()).append_1($commonLabels.COLON_SEP).append_1($this.getCpuFamily_0())
        $stringMaker.append_1($commonSeps.NEW_LINE)
        $stringMaker.append_1([CpuInfo]::MODEL.toString_0()).append_1($commonLabels.COLON_SEP).append_1($this.getModel_0())
        $stringMaker.append_1($commonSeps.NEW_LINE)
        $stringMaker.append_1([CpuInfo]::MODELNAME.toString_0()).append_1($commonLabels.COLON_SEP).append_1($this.getModelName_0())
        $stringMaker.append_1($commonSeps.NEW_LINE)
        $stringMaker.append_1([CpuInfo]::STEPPING.toString_0()).append_1($commonLabels.COLON_SEP).append_1($this.getStepping_0())
        $stringMaker.append_1($commonSeps.NEW_LINE)
        $stringMaker.append_1([CpuInfo]::CPUMHZ.toString_0()).append_1($commonLabels.COLON_SEP).append_1($this.getCpuSpeed_0())
        $stringMaker.append_1($commonSeps.NEW_LINE)
        $stringMaker.append_1([CpuInfo]::CACHESIZE.toString_0()).append_1($commonLabels.COLON_SEP).append_1($this.getCacheSize_0())
        return $stringMaker.toString_0()
        return $null
    }
}


