# Generated Code Do Not Modify
# package org.allbinary.gui.swing.workers

class JListSwingWorker : SwingWorker {
    [object] $jList = $null
    [object] $listModel = $null

    [void] initFields_JListSwingWorker() {
    }
    [object] jinit_JListSwingWorker_2($jList_l, $listModel_l) {
        $this.jinit_SwingWorker_0()
        $this.initFields_JListSwingWorker()
        $this.setJList_1($jList_l)
        $this.setListModel_1($listModel_l)
        return $this
    }
    [object] doInBackground_0() {
        return $null
        return $null
    }
    [void] done_0() {
        $this.getJList_0().setModel_1($this.getListModel_0())
    }
    [object] getJList_0() {
        return $this.jList
        return $null
    }
    [void] setJList_1($jList_l) {
        $this.jList = $jList_l
    }
    [object] getListModel_0() {
        return $this.listModel
        return $null
    }
    [void] setListModel_1($listModel_l) {
        $this.listModel = $listModel_l
    }
}


