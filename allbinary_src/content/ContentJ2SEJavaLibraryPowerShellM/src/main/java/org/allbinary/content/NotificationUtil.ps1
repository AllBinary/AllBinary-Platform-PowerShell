# Generated Code Do Not Modify
# package org.allbinary.content

class NotificationUtil : JObject {
    [object] $notificationManager = $null
    static [object] $SINGLETON = $null

    static NotificationUtil() {
        [NotificationUtil]::SINGLETON = [NotificationUtil]::new().jinit_NotificationUtil_0()
    }

    [void] initFields_NotificationUtil() {
        $this.notificationManager = [ResourceUtil]::getInstance_0().getContext_0().getSystemService_1([Context]::NOTIFICATION_SERVICE)
    }

    [object] jinit_NotificationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_NotificationUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [NotificationUtil]::SINGLETON
        return $null
    }
    [void] notify_3($command, $resource, $message) {
        $context = [ResourceUtil]::getInstance_0().getContext_0()
        $intent = [CommandUriAction]::getInstance_0().getIntent_1($command)
        $integer = [ResourceUtil]::getInstance_0().getResourceId_1($resource)
        $notification = [Notification]::new().jinit_Notification_3($integer.intValue_0(), $message, [JSystem]::currentTimeMillis_0())
        $pendingIntent = [PendingIntent]::getActivity_4($context, 0, $intent, 0)
        $notification.setLatestEventInfo_4($context, $command.getLabel_0(), $message, $pendingIntent)
        $this.notificationManager.notify_2([TsUtil]::getInstance_0().hashCode_1($command), $notification)
    }
}


