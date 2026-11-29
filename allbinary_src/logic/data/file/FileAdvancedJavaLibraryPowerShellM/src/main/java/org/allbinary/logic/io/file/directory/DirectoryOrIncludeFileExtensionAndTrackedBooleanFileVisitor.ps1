# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory

class DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor : IncludeFileExtensionsBooleanFileVisitor {
    [object] $trackedStrings = $null
    [object] $gitProcessHelper = $null
    [object] $includesString = $null

    [void] initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor() {
        $this.trackedStrings = [TrackedStrings]::getInstance_0()
        $this.gitProcessHelper = [GitProcessHelper]::getInstance_0()
    }
    [object] jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1($filterStringBasicArrayList_l) {
        $this.jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList_l)
        $this.initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
        $this.includesString = $null
        return $this
    }
    [object] jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2($filterStringBasicArrayList_l, $includesString_l) {
        $this.jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList_l)
        $this.initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
        $this.includesString = $includesString_l
        return $this
    }
    [object] visit_1($file) {
        if ($file.isDirectory_0()) {
            return $true
        }
        if ((([JR]::isNull($this.includesString)) -or ($file.getAbsolutePath_0().indexOf_1($this.includesString) -ge 0))) {
            return ([IncludeFileExtensionsBooleanFileVisitor]$this).visit_1($file)
        } else {
            return $false
        }
        return $null
    }
    [object] visit_2($file, $fileNameString) {
        $filePath = $file.getPath_0()
        if (([IncludeFileExtensionsBooleanFileVisitor]$this).visit_2($file, $fileNameString)) {
            if ((-not ((($filePath.contains_1($this.trackedStrings.APPLICATION) -or $filePath.contains_1($this.trackedStrings.APP)) -or $filePath.contains_1($this.trackedStrings.HTML_TEMP))))) {
                if ((-not (($filePath.contains_1($this.trackedStrings.TARGET_PATH_WINDOWS) -or $filePath.contains_1($this.trackedStrings.TARGET_PATH_UNIX))))) {
                    if ($this.gitProcessHelper.isTracked_1($file)) {
                        return $true
                    } else {
                    }
                } else {
                }
            } else {
            }
        }
        return $false
        return $null
    }
    static [void] main_1($args_) {
        $commonFileStrings = [CommonDataFileStrings]::getInstance_0()
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $list.add_1($commonFileStrings.JAVA)
        $filePath = "G:\mnt\bc\mydev\games\ZeptoRacer\platform\j2se\ZeptoRacerStaticPathsJ2SEM\target\dependency\org\allbinary\logic\system\security\licensing\ZeptoRacerPCClientInformation.java"
        $result = [DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor]::new().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1($list).visit_1([AbFile]::createAbFileFromRawPath_1($filePath))
        [JSystem]::out.println_1((($filePath + ' is Tracked: ') + [JR]::str($result)))
    }
}


