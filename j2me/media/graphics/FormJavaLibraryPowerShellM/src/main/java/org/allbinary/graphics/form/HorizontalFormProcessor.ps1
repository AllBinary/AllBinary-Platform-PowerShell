# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class HorizontalFormProcessor : Processor {
    [object] $scrollCurrentSelectionForm = $null

    [void] initFields_HorizontalFormProcessor() {
    }
    [object] jinit_HorizontalFormProcessor_1($scrollCurrentSelectionForm_l) {
        $this.jinit_Processor_0()
        $this.initFields_HorizontalFormProcessor()
        $this.scrollCurrentSelectionForm = $scrollCurrentSelectionForm_l
        return $this
    }
    [void] process_0() {
        $this.scrollCurrentSelectionForm.processHorizontalForm_0()
        $this.scrollCurrentSelectionForm.processor = [Processor]::getInstance_0()
    }
}


