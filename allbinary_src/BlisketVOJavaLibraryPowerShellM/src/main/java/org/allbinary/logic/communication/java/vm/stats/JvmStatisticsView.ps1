# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats

class JvmStatisticsView : JvmStatisticsMapping {
    static [string] $jinterfaces = ' DomNodeInterface '

    [void] initFields_JvmStatisticsView() {
    }
    [object] jinit_JvmStatisticsView_0() {
        $this.jinit_JvmStatisticsMapping_0()
        $this.initFields_JvmStatisticsView()
        return $this
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.toHashMap_0()
        $node = [ModDomHelper]::createNameValueNodes_3($document, [JvmStatisticsData]::NAME, $hashMap)
        return $node
        return $null
    }
}


