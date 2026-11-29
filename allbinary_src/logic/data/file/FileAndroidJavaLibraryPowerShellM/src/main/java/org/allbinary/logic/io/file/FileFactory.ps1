# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FileFactory : JObject {
    [object] $context = $null
    static [object] $SINGLETON = $null

    static FileFactory() {
        [FileFactory]::SINGLETON = [FileFactory]::new().jinit_FileFactory_1([ResourceUtil]::getInstance_0().getContext_0())
    }

    [void] initFields_FileFactory() {
    }
    [object] jinit_FileFactory_1($context_l) {
        $this.jinit_JObject_0()
        $this.initFields_FileFactory()
        $this.context = $context_l
        return $this
    }
    static [object] getInstance_0() {
        return [FileFactory]::SINGLETON
        return $null
    }
    [object] isFile_1($path) {
        try {
            $this.context.openFileInput_1($path)
            return $true
        } catch {
            $jcaughtN68146 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68146, [FileNotFoundException])) {
                $e = $jcaughtN68146
            return $false
            } else {
                throw $jcaughtN68146
            }
        }
        return $null
    }
    [object] getContext_0() {
        return $this.context
        return $null
    }
    [object] getFile_1($filePath) {
        return [AbFile]::createAbFileFromRawPath_1($filePath)
        return $null
    }
    [object] getInstance_2($file, $childFilePath) {
        return [AbFile]::createAbFileWithChild_2($file, $childFilePath)
        return $null
    }
}


