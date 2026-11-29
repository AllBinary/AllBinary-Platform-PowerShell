# Generated Code Do Not Modify
# package views.generic.address

class StatesView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_StatesView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_StatesView_0() {
        $this.jinit_JObject_0()
        $this.initFields_StatesView()
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            $node = $document.createElement_1([StreetAddressData]::STATES)
            $statesFile = (([URLGLOBALS]::getMainPath_0() + [FREEBLISKET_PATH_GLOBALS]::getInstance_0().LINEDATAPATH) + 'states.txt')
            $lineReader = [LineReader]::new().jinit_LineReader_1($statesFile)
            while ($lineReader.hasNext_0()) {
                $option = $lineReader.next_0()
                $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [StreetAddressData]::STATE, $option))
            }
            return $node
        } catch {
            $jcaughtN70178 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70178, [Exception])) {
                $e = $jcaughtN70178
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            return $null
            } else {
                throw $jcaughtN70178
            }
        }
        return $null
    }
}


