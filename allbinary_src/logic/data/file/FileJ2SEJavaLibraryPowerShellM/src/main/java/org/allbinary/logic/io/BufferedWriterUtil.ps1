# Generated Code Do Not Modify
# package org.allbinary.logic.io

class BufferedWriterUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $commonLabels = $null
    [object] $REMOVING_OLD = $null
    static [object] $instance = $null

    static BufferedWriterUtil() {
        [BufferedWriterUtil]::instance = [BufferedWriterUtil]::new().jinit_BufferedWriterUtil_0()
    }

    [void] initFields_BufferedWriterUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonLabels = [CommonLabels]::getInstance_0()
        $this.REMOVING_OLD = 'Remove old for overwriting: '
    }

    [object] jinit_BufferedWriterUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BufferedWriterUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [BufferedWriterUtil]::instance
        return $null
    }
    [void] overwrite_2([string]$path, [string]$data) {
        $abFile = [AbFile]::createAbFile_1($path)
        if ($abFile.exists_0()) {
            $this.logUtil.putF_3(($this.REMOVING_OLD + $path), $this, $this.commonStrings.CREATE)
            $abFile.delete_0()
        } else {
            $name = [AbPathData]::getInstance_0().removeNameFromPath_1($path)
            $abFileDirectory = [AbFile]::createAbFile_1($name)
            if ($abFileDirectory.exists_0()) {
            } else {
                $stringBuilder = [StringMaker]::new().jinit_StringMaker_0()
                $this.logUtil.putF_3($stringBuilder.append_1($this.commonStrings.CREATE).append_1($this.commonLabels.COLON_SEP).append_1($name).toString_0(), $this, $this.commonStrings.CREATE)
                $result = $abFileDirectory.mkdirs_0()
                $stringBuilder.delete_2(0, $stringBuilder.length_0())
                $this.logUtil.putF_3($stringBuilder.append_1($this.commonLabels.RESULT_).appendboolean_1($result).toString_0(), $this, $this.commonStrings.CREATE)
            }
        }
        $this.write_2($abFile, $data)
    }
    [void] overwrite_2([object]$abFile, [string]$data) {
        if ($abFile.exists_0()) {
            $this.logUtil.putF_3(($this.REMOVING_OLD + $abFile.getPath_0()), $this, $this.commonStrings.CREATE)
            $abFile.delete_0()
        } else {
            $name = [AbPathData]::getInstance_0().removeNameFromPath_1($abFile.getAbsolutePath_0())
            $abFileDirectory = [AbFile]::createAbFile_1($name)
            if ($abFileDirectory.exists_0()) {
            } else {
                $stringBuilder = [StringMaker]::new().jinit_StringMaker_0()
                $this.logUtil.putF_3($stringBuilder.append_1($this.commonStrings.CREATE).append_1($this.commonLabels.COLON_SEP).append_1($name).toString_0(), $this, $this.commonStrings.CREATE)
                $result = $abFileDirectory.mkdirs_0()
                $stringBuilder.delete_2(0, $stringBuilder.length_0())
                $this.logUtil.putF_3($stringBuilder.append_1($this.commonLabels.RESULT_).appendboolean_1($result).toString_0(), $this, $this.commonStrings.CREATE)
            }
        }
        $this.write_2($abFile, $data)
    }
    [void] write_2($abFile, $data) {
        $fileOut = [BufferedWriter]::new().jinit_BufferedWriter_1([FileWriter]::new().jinit_FileWriter_1([AbFileNativeUtil]::get_1($abFile)))
        $fileOut.write_3($data, 0, $data.length_0())
        $fileOut.newLine_0()
        $fileOut.flush_0()
    }
}


