# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class VerticalFormProcessor : Processor {
    [object] $scrollCurrentSelectionForm = $null

    [void] initFields_VerticalFormProcessor() {
    }
    [object] jinit_VerticalFormProcessor_1($scrollCurrentSelectionForm_l) {
        $this.jinit_Processor_0()
        $this.initFields_VerticalFormProcessor()
        $this.scrollCurrentSelectionForm = $scrollCurrentSelectionForm_l
        return $this
    }
    [void] process_0() {
        $this.scrollCurrentSelectionForm.processVerticalForm_0()
        $this.scrollCurrentSelectionForm.processor = [Processor]::getInstance_0()
    }
}


