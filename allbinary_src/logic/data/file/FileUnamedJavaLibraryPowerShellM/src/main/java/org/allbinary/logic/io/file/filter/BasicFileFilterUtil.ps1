# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.filter

class BasicFileFilterUtil : JObject {

    [void] initFields_BasicFileFilterUtil() {
    }
    [object] jinit_BasicFileFilterUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicFileFilterUtil()
        return $this
    }
    static [object] getInstance_1($extension) {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($extension)
        $includeFileExtensionsBooleanFileVisitor = [IncludeFileExtensionsBooleanFileVisitor]::new().jinit_IncludeFileExtensionsBooleanFileVisitor_1($vector)
        return [VisitorFileFilter]::new().jinit_VisitorFileFilter_1($includeFileExtensionsBooleanFileVisitor)
        return $null
    }
}


