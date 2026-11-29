# Generated Code Do Not Modify
# package org.allbinary.android

class AndroidServicesUtil : JObject {
    [object] $logUtil = $null
    [object] $resourceUtil = $null
    [object] $SERVICE_LIMIT_MAX = 0
    [object] $IS_SERVICE_RUNNING = $null
    [object] $SERVICE_NOT_FOUND_RUNNING = $null
    static [object] $instance = $null

    static AndroidServicesUtil() {
        [AndroidServicesUtil]::instance = [AndroidServicesUtil]::new().jinit_AndroidServicesUtil_0()
    }

    [void] initFields_AndroidServicesUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.resourceUtil = [ResourceUtil]::getInstance_0()
        $this.SERVICE_LIMIT_MAX = 1000
        $this.IS_SERVICE_RUNNING = 'isServiceRunning'
        $this.SERVICE_NOT_FOUND_RUNNING = 'Service not found Running: '
    }

    [object] jinit_AndroidServicesUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidServicesUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AndroidServicesUtil]::instance
        return $null
    }
    [object] isServiceRunning_1($name) {
        $activityManager = $this.resourceUtil.getContext_0().getSystemService_1([Context]::ACTIVITY_SERVICE)
        $runningServicesList = $activityManager.getRunningServices_1($this.SERVICE_LIMIT_MAX)
        $runningServiceInfo = $null
        $serviceComponent = $null
        $serviceName = $null
        $size = $runningServicesList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $runningServiceInfo = $runningServicesList.get_1($index)
            $serviceComponent = $runningServiceInfo.service
            $serviceName = $serviceComponent.toString_0()
            if (($serviceName.indexOf_1($name) -ge 0)) {
                return $true
            }
        }
        $this.logUtil.putF_3(($this.SERVICE_NOT_FOUND_RUNNING + $name), $this, $this.IS_SERVICE_RUNNING)
        return $false
        return $null
    }
}


