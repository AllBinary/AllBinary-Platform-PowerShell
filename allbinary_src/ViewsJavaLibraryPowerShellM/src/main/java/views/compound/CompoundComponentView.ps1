# Generated Code Do Not Modify
# package views.compound

class CompoundComponentView : HttpStoreComponentView {
    [object] $logUtil = $null

    [void] initFields_CompoundComponentView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CompoundComponentView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_CompoundComponentView()
        return $this
    }
    [object] view_0() {
        try {
            $success = [XmlDocumentHelper]::toString_1($this.getDoc_0())
            $result = [CompoundTransform]::new().jinit_CompoundTransform_1($this.getTransformInfoInterface_0()).translate_1($success)
            return $result
        } catch {
            $jcaughtN70035 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70035, [Exception])) {
                $e = $jcaughtN70035
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70035
            }
        }
        return $null
    }
}


