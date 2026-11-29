# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.subscriber

class SubscriberUser : User {
    [object] $subscription = $null

    [void] initFields_SubscriberUser() {
    }
    [object] jinit_SubscriberUser_0() {
        $this.jinit_User_0()
        $this.initFields_SubscriberUser()
        $this.subscription = [Subscription]::new().jinit_Subscription_0()
        return $this
    }
    [object] jinit_SubscriberUser_1($userHashMap) {
        $this.jinit_User_1($userHashMap)
        $this.initFields_SubscriberUser()
        $this.subscription = [Subscription]::new().jinit_Subscription_0()
        return $this
    }
    [void] validateSession_1($weblisketSession) {
        ([User]$this).validateSession_1($weblisketSession)
        $this.updateSession_1($weblisketSession)
    }
    [void] updateSession_1($weblisketSession) {
        $weblisketSession.setStoreName_1($this.getPermissions_0())
    }
    [object] isSessionValid_0() {
        return $this.subscription.isSubscribed_0()
        return $null
    }
}


