# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class TempHorizontalFormProcessor : Processor {
    [object] $scrollCurrentSelectionForm = $null

    [void] initFields_TempHorizontalFormProcessor() {
    }
    [object] jinit_TempHorizontalFormProcessor_1($scrollCurrentSelectionForm_l) {
        $this.jinit_Processor_0()
        $this.initFields_TempHorizontalFormProcessor()
        $this.scrollCurrentSelectionForm = $scrollCurrentSelectionForm_l
        return $this
    }
    [void] process_0() {
        $this.scrollCurrentSelectionForm.processTempHorizontalForm_0()
        $this.scrollCurrentSelectionForm.processor = [Processor]::getInstance_0()
    }
}


