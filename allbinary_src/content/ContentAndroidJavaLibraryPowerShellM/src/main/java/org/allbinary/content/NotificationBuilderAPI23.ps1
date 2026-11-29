# Generated Code Do Not Modify
# package org.allbinary.content

class NotificationBuilderAPI23 : NotificationBuilder {

    [void] initFields_NotificationBuilderAPI23() {
    }

    [object] jinit_NotificationBuilderAPI23_0() {
        $this.jinit_NotificationBuilder_0()
        $this.initFields_NotificationBuilderAPI23()
        return $this
    }
    [object] build_5($context, $command, $message, $integer, $pendingIntent) {
        $notification = [Builder]::new().jinit_Builder_1($context).setSmallIcon_1($integer.intValue_0()).setTicker_1($message).setWhen_1([JSystem]::currentTimeMillis_0()).setContentTitle_1($command.getLabel_0()).setContentText_1($message).setContentIntent_1($pendingIntent).build_0()
        return $notification
        return $null
    }
}


