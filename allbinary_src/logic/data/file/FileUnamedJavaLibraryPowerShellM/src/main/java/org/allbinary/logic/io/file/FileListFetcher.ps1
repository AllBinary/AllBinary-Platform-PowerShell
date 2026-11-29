# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FileListFetcher : JObject {
    [object] $subDirectory = $null
    static [object] $instance = $null

    static FileListFetcher() {
        [FileListFetcher]::instance = [FileListFetcher]::new().jinit_FileListFetcher_0()
    }

    [void] initFields_FileListFetcher() {
        $this.subDirectory = [SubDirectory]::getInstance_0()
    }

    [object] jinit_FileListFetcher_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileListFetcher()
        return $this
    }
    static [object] getInstance_0() {
        return [FileListFetcher]::instance
        return $null
    }
    [object] getFiles_1($path) {
        try {
            $files = $this.subDirectory.search_1([AbFile]::createAbFile_1($path))
            return $files
        } catch {
            $jcaughtN68931 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68931, [Exception])) {
                $e = $jcaughtN68931
            $e.printStackTrace_0()
            [JSystem]::out.println_1(((('Error: ' + [JR]::str($e)) + "`nMsg: ") + $e.getMessage_0()))
            } else {
                throw $jcaughtN68931
            }
        }
        return $null
        return $null
    }
    [object] getFiles_2([string]$path, [array]$includeExtensions) {
        try {
            $includeExtensionBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $size = $includeExtensions.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $includeExtensionBasicArrayList.add_1($includeExtensions[$index])
            }
            $visitorFileFilter = [VisitorFileFilter]::new().jinit_VisitorFileFilter_1([DirectoryOrIncludeFileExtensionBooleanFileVisitor]::new().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1($includeExtensionBasicArrayList))
            $files = $this.subDirectory.search_2($visitorFileFilter, [AbFile]::createAbFile_1($path))
            return $files
        } catch {
            $jcaughtN69223 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69223, [Exception])) {
                $e = $jcaughtN69223
            $e.printStackTrace_0()
            [JSystem]::out.println_1(((('Error: ' + [JR]::str($e)) + "`nMsg: ") + $e.getMessage_0()))
            } else {
                throw $jcaughtN69223
            }
        }
        return $null
        return $null
    }
    [object] getFiles_2([string]$path, [string]$includeExtension) {
        try {
            $includeExtensionBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $includeExtensionBasicArrayList.add_1($includeExtension)
            $visitorFileFilter = [VisitorFileFilter]::new().jinit_VisitorFileFilter_1([DirectoryOrIncludeFileExtensionBooleanFileVisitor]::new().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1($includeExtensionBasicArrayList))
            $files = $this.subDirectory.search_2($visitorFileFilter, [AbFile]::createAbFile_1($path))
            return $files
        } catch {
            $jcaughtN69840 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69840, [Exception])) {
                $e = $jcaughtN69840
            $e.printStackTrace_0()
            [JSystem]::out.println_1(((('Error: ' + [JR]::str($e)) + "`nMsg: ") + $e.getMessage_0()))
            } else {
                throw $jcaughtN69840
            }
        }
        return $null
        return $null
    }
    [object] getFiles_3($path, $pathIncludes, $includeExtension) {
        try {
            $includeExtensionBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $includeExtensionBasicArrayList.add_1($includeExtension)
            $visitorFileFilter = [VisitorFileFilter]::new().jinit_VisitorFileFilter_1([DirectoryOrIncludeFileExtensionBooleanFileVisitor]::new().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2($includeExtensionBasicArrayList, $pathIncludes))
            $files = $this.subDirectory.search_2($visitorFileFilter, [AbFile]::createAbFile_1($path))
            return $files
        } catch {
            $jcaughtN70320 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70320, [Exception])) {
                $e = $jcaughtN70320
            $e.printStackTrace_0()
            [JSystem]::out.println_1(((('Error: ' + [JR]::str($e)) + "`nMsg: ") + $e.getMessage_0()))
            } else {
                throw $jcaughtN70320
            }
        }
        return $null
        return $null
    }
    [object] getTrackedFiles_2([string]$path, [array]$includeExtensions) {
        try {
            $includeExtensionBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $size = $includeExtensions.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $includeExtensionBasicArrayList.add_1($includeExtensions[$index])
            }
            $visitorFileFilter = [VisitorFileFilter]::new().jinit_VisitorFileFilter_1([DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor]::new().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1($includeExtensionBasicArrayList))
            $files = $this.subDirectory.search_2($visitorFileFilter, [AbFile]::createAbFile_1($path))
            return $files
        } catch {
            $jcaughtN70832 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70832, [Exception])) {
                $e = $jcaughtN70832
            $e.printStackTrace_0()
            [JSystem]::out.println_1(((('Error: ' + [JR]::str($e)) + "`nMsg: ") + $e.getMessage_0()))
            } else {
                throw $jcaughtN70832
            }
        }
        return $null
        return $null
    }
    [object] getTrackedFiles_2([string]$path, [string]$includeExtension) {
        try {
            $includeExtensionBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $includeExtensionBasicArrayList.add_1($includeExtension)
            $visitorFileFilter = [VisitorFileFilter]::new().jinit_VisitorFileFilter_1([DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor]::new().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1($includeExtensionBasicArrayList))
            $files = $this.subDirectory.search_2($visitorFileFilter, [AbFile]::createAbFile_1($path))
            return $files
        } catch {
            $jcaughtN71449 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71449, [Exception])) {
                $e = $jcaughtN71449
            $e.printStackTrace_0()
            [JSystem]::out.println_1(((('Error: ' + [JR]::str($e)) + "`nMsg: ") + $e.getMessage_0()))
            } else {
                throw $jcaughtN71449
            }
        }
        return $null
        return $null
    }
    [object] getDirectories_1($path) {
        try {
            $visitorFileFilter = [VisitorFileFilter]::new().jinit_VisitorFileFilter_1([DirectoryBooleanFileVisitor]::new().jinit_DirectoryBooleanFileVisitor_0())
            $files = $this.subDirectory.search_2($visitorFileFilter, [AbFile]::createAbFile_1($path))
            return $files
        } catch {
            $jcaughtN71929 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71929, [Exception])) {
                $e = $jcaughtN71929
            $e.printStackTrace_0()
            [JSystem]::out.println_1(((('Error: ' + [JR]::str($e)) + "`nMsg: ") + $e.getMessage_0()))
            } else {
                throw $jcaughtN71929
            }
        }
        return $null
        return $null
    }
}


