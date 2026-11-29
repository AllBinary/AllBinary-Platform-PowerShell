# Generated Code Do Not Modify
# package org.allbinary.logic.io

class BufferedIOUtil : JObject {

    [void] initFields_BufferedIOUtil() {
    }

    [object] jinit_BufferedIOUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BufferedIOUtil()
        return $this
    }
    static [void] copy_2($backupFile, $backupFileBak) {
        $line = [StringUtil]::getInstance_0().EMPTY_STRING
        $tmpOut = [BufferedWriter]::new().jinit_BufferedWriter_1([FileWriter]::new().jinit_FileWriter_1([AbFileNativeUtil]::get_1($backupFileBak)))
        $tmpIn = [BufferedReader]::new().jinit_BufferedReader_1([FileReader]::new().jinit_FileReader_1([AbFileNativeUtil]::get_1($backupFile)))
        while ($tmpIn.ready_0()) {
            $line = $tmpIn.readLine_0()
            $tmpOut.write_3($line, 0, $line.length_0())
            $tmpOut.newLine_0()
        }
        $tmpOut.flush_0()
    }
}


