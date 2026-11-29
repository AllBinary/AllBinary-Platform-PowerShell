# Generated Code Do Not Modify
# package tags

class TransformTag : TransformInfoTag {
    [object] $logUtil = $null

    [void] initFields_TransformTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformTag_0() {
        $this.jinit_TransformInfoTag_1([ViewHelperFactory]::new().jinit_ViewHelperFactory_0())
        $this.initFields_TransformTag()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] jinit_TransformTag_1($tagHelperFactoryInterface_l) {
        $this.jinit_TransformInfoTag_1($tagHelperFactoryInterface_l)
        $this.initFields_TransformTag()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] view_0() {
        try {
            $result = [JR]::getClass($this.getHelper_0()).getMethod_2('view', $null).invoke_2($this.getHelper_0(), $null)
            return $result
        } catch {
            $jcaughtN69227 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69227, [Exception])) {
                $e = $jcaughtN69227
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69227
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3(("Creating with: `n" + $this.getPropertiesHashMap_0().toString_0()), $this, $this.tagStrings.DO_START_TAG)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('ViewTag Start For: ')
                $stringBuffer.append_1($this.getName_0())
                $stringBuffer.append_1("`nViewFile: ")
                $stringBuffer.append_1($this.getObjectFile_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.tagStrings.DO_START_TAG)
            }
            $this.setHelper_0()
            $this.pageContext.getOut_0().print_1($this.view_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3('Tag End', $this, $this.tagStrings.DO_START_TAG)
            }
            return [JR]::getStatic([TransformTag], 'SKIP_BODY')
        } catch {
            $jcaughtN69557 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69557, [LicensingException])) {
                $e = $jcaughtN69557
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([TransformTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN69557, [Exception])) {
                $e = $jcaughtN69557
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([TransformTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN69557
            }
        }
        return $null
    }
}


