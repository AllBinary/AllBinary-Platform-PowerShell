# Generated Code Do Not Modify
# package dynamic

class NativeLibraryHelper : JObject {
    [object] $library = $null

    [void] initFields_NativeLibraryHelper() {
    }
    [object] jinit_NativeLibraryHelper_1($library_l) {
        $this.jinit_JObject_0()
        $this.initFields_NativeLibraryHelper()
        $this.library = $library_l
        return $this
    }
    [void] load_0() {
        [JSystem]::loadLibrary_1($this.library)
    }
}


