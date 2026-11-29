# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory

class SubDirectory : JObject {
    [object] $directory = $null
    static [object] $instance = $null

    static SubDirectory() {
        [SubDirectory]::instance = [SubDirectory]::new().jinit_SubDirectory_0()
    }

    [void] initFields_SubDirectory() {
        $this.directory = [Directory]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [SubDirectory]::instance
        return $null
    }
    [object] jinit_SubDirectory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SubDirectory()
        return $this
    }
    [object] search_2([object]$fileFilter, [object]$file) {
        return $this.directory.search_3($fileFilter, $file, $true)
        return $null
    }
    [object] search_1($file) {
        return $this.directory.search_2($file, $true)
        return $null
    }
    [object] search_2([string]$searchValue, [object]$file) {
        return $this.directory.search_3($searchValue, $file, $true)
        return $null
    }
    [object] search_2([int]$level, [object]$file) {
        return $this.directory.search_3($level, $file, $true)
        return $null
    }
    static [object] toString_1($files) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $NEW_LINE = [CommonSeps]::getInstance_0().NEW_LINE
        $size = $files.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $file = $files.get_1($index)
            $stringBuffer.append_1($file.getPath_0())
            $stringBuffer.append_1($NEW_LINE)
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


