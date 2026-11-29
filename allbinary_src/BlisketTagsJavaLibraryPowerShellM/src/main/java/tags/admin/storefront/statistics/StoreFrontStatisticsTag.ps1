# Generated Code Do Not Modify
# package tags.admin.storefront.statistics

class StoreFrontStatisticsTag : StoreValidationTransformTag {

    [void] initFields_StoreFrontStatisticsTag() {
    }
    [object] jinit_StoreFrontStatisticsTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_StoreFrontStatisticsTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    $this.setName_1('Validation StoreFrontStatistics View')
                    $this.setObjectFile_1('views.admin.storefront.statistics.ValidationStoreFrontStatisticsView')
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67441 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67441, [LicensingException])) {
                $e = $jcaughtN67441
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreFrontStatisticsTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN67441, [Exception])) {
                $e = $jcaughtN67441
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreFrontStatisticsTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67441
            }
        }
        return $null
    }
}


