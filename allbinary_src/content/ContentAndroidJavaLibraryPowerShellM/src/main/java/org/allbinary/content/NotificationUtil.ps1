# Generated Code Do Not Modify
# package org.allbinary.content

class NotificationUtil : JObject {
    [object] $logUtil = $null
    [object] $notificationManager = $null
    [object] $notificationBuilder = $null
    static [object] $SINGLETON = $null

    static NotificationUtil() {
        [NotificationUtil]::SINGLETON = [NotificationUtil]::new().jinit_NotificationUtil_0()
    }

    [void] initFields_NotificationUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.notificationManager = [ResourceUtil]::getInstance_0().getContext_0().getSystemService_1([Context]::NOTIFICATION_SERVICE)
    }
    static [object] getInstance_0() {
        return [NotificationUtil]::SINGLETON
        return $null
    }
    [object] jinit_NotificationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_NotificationUtil()
        $SDK_VERSION = [AndroidInfoFactory]::getInstance_0().getVersion_0()
        if (($SDK_VERSION -gt 22)) {
            $this.notificationBuilder = [NotificationBuilderAPI23]::new().jinit_NotificationBuilderAPI23_0()
        } else {
            $this.notificationBuilder = [NotificationBuilder]::NULL_NOTIFICATION_BUILDER
        }
        return $this
    }
    [void] notify_3($command, $resource, $message) {
        $context = [ResourceUtil]::getInstance_0().getContext_0()
        $intent = [CommandUriAction]::getInstance_0().getIntent_1($command)
        $integer = [ResourceUtil]::getInstance_0().getResourceId_1($resource)
        $FLAG_IMMUTABLE = ([int]1 -shl 26)
        $SDK_VERSION = [AndroidInfoFactory]::getInstance_0().getVersion_0()
        $pendingIntent = [PendingIntent]::getActivity_4($context, 0, $intent, $(if (($SDK_VERSION -gt 22)) { ,($FLAG_IMMUTABLE) } else { ,(0) }))
        if (([JR]::isNull($this.notificationBuilder))) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.EXCEPTION, $this, $commonStrings.NOT_IMPLEMENTED)
            return
        }
        $this.notificationBuilder.build_5($context, $command, $message, $integer, $pendingIntent)
    }
}


