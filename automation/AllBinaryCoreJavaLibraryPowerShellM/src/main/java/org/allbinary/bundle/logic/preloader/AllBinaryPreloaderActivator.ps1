# Generated Code Do Not Modify
# package org.allbinary.bundle.logic.preloader

class AllBinaryPreloaderActivator : JObject {
    static [string] $jinterfaces = ' BundleActivator '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    static [object] $context = $null
    static [object] $CRYPT_REGISTRY_NAME = 'bundle.abcs.logic.system.loader.CryptService'

    [void] initFields_AllBinaryPreloaderActivator() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_AllBinaryPreloaderActivator_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllBinaryPreloaderActivator()
        return $this
    }
    static [object] getBundleContext_0() {
        return [AllBinaryPreloaderActivator]::context
        return $null
    }
    [void] start_1($context_l) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'start')
            [AllBinaryPreloaderActivator]::context = $context_l
            $this.registerAsService_0()
        } catch {
            $jcaughtN69276 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69276, [Exception])) {
                $e = $jcaughtN69276
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'start', $e)
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69276
            }
        }
    }
    [void] registerAsService_0() {
        $properties = [StdUtil]::getInstance_0().createHashtable_0()
        $serviceRegistration = [AllBinaryPreloaderActivator]::context.registerService_3([AllBinaryPreloaderActivator]::CRYPT_REGISTRY_NAME, [CryptServiceFactory]::new().jinit_CryptServiceFactory_0(), $properties)
        $serviceReference = $serviceRegistration.getReference_0()
        $serviceReference = [AllBinaryPreloaderActivator]::context.getServiceReference_1([AllBinaryPreloaderActivator]::CRYPT_REGISTRY_NAME)
        if (([JR]::isNull($serviceReference))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Such Service Reference'))
        }
    }
    [void] stop_1($context_l) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'stop')
    }
}


