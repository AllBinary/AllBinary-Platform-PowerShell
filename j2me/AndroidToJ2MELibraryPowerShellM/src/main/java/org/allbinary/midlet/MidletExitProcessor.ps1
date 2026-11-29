# Generated Code Do Not Modify
# package org.allbinary.midlet

class MidletExitProcessor : Processor {
    [object] $midlet = $null

    [void] initFields_MidletExitProcessor() {
    }
    [object] jinit_MidletExitProcessor_1($midlet_l) {
        $this.jinit_Processor_0()
        $this.initFields_MidletExitProcessor()
        $this.midlet = $midlet_l
        return $this
    }
    [void] process_0() {
        $this.midlet.exit_0()
    }
}


