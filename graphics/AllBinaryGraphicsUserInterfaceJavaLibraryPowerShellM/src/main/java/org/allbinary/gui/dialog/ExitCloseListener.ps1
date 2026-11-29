# Generated Code Do Not Modify
# package org.allbinary.gui.dialog

class ExitCloseListener : JObject {
    static [string] $jinterfaces = ' CloseJDialogListenerInterface '

    [void] initFields_ExitCloseListener() {
    }
    [object] jinit_ExitCloseListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_ExitCloseListener()
        return $this
    }
    [void] onClose_0() {
        [JSystem]::exit_1([JR]::i32(-1))
    }
}


