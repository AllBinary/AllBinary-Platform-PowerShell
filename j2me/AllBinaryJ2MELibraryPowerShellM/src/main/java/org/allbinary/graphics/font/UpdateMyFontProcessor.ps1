# Generated Code Do Not Modify
# package org.allbinary.graphics.font

class UpdateMyFontProcessor : MyFontProcessor {
    [object] $updateMeasurementProcessor = $null

    [void] initFields_UpdateMyFontProcessor() {
    }
    [object] jinit_UpdateMyFontProcessor_1($keyValueDrawCharArray) {
        $this.jinit_MyFontProcessor_0()
        $this.initFields_UpdateMyFontProcessor()
        $this.updateMeasurementProcessor = $keyValueDrawCharArray
        return $this
    }
    [void] process_1($graphics) {
        $this.updateMeasurementProcessor.updateMeasurement_1($graphics)
    }
}


