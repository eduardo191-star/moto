.class Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;
.super Landroid/telephony/ims/ProvisioningManager$Callback;
.source "ImsPhoneCallTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4722
    iput-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    invoke-direct {p0}, Landroid/telephony/ims/ProvisioningManager$Callback;-><init>()V

    return-void
.end method

.method private blacklist queueAndSendProvisioningChanged(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$ProvisioningItem;)V
    .registers 4

    .line 4771
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    # getter for: Lcom/android/internal/telephony/CallTracker;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    invoke-static {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->access$200(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;)Lcom/android/internal/telephony/flags/FeatureFlags;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->updateImsServiceByGatheringProvisioningChanges()Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    .line 4775
    :cond_d
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    invoke-static {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->-$$Nest$fgetmProvisioningItemQueue(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 4778
    iget-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    const/16 v0, 0x24

    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_2e

    .line 4779
    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    const-wide/16 v0, 0x32

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_2e
    return-void
.end method

.method private blacklist sendConfigChangedIntent(ILjava/lang/String;)V
    .registers 6

    .line 4760
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendConfigChangedIntent - ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 4761
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.intent.action.IMS_CONFIG_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4762
    const-string v1, "item"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 4763
    const-string p1, "value"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 4764
    iget-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object p1, p1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    if-eqz p1, :cond_4d

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_4d

    .line 4765
    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    :cond_4d
    return-void
.end method


# virtual methods
.method public whitelist onProvisioningIntChanged(II)V
    .registers 4

    .line 4727
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    # getter for: Lcom/android/internal/telephony/CallTracker;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    invoke-static {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->access$000(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;)Lcom/android/internal/telephony/flags/FeatureFlags;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->updateImsServiceByGatheringProvisioningChanges()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 4728
    new-instance v0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$ProvisioningItem;

    invoke-direct {v0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$ProvisioningItem;-><init>(II)V

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->queueAndSendProvisioningChanged(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$ProvisioningItem;)V

    return-void

    .line 4734
    :cond_15
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->sendConfigChangedIntent(ILjava/lang/String;)V

    .line 4735
    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object p2, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    if-eqz p2, :cond_31

    const/16 p2, 0x1c

    if-eq p1, p2, :cond_2e

    const/16 p2, 0xa

    if-eq p1, p2, :cond_2e

    const/16 p2, 0xb

    if-ne p1, p2, :cond_31

    .line 4741
    :cond_2e
    invoke-static {p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->-$$Nest$mupdateImsServiceConfig(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;)V

    :cond_31
    return-void
.end method

.method public whitelist onProvisioningStringChanged(ILjava/lang/String;)V
    .registers 4

    .line 4747
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->this$0:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    # getter for: Lcom/android/internal/telephony/CallTracker;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    invoke-static {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->access$100(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;)Lcom/android/internal/telephony/flags/FeatureFlags;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->updateImsServiceByGatheringProvisioningChanges()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 4748
    new-instance v0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$ProvisioningItem;

    invoke-direct {v0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$ProvisioningItem;-><init>(ILjava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->queueAndSendProvisioningChanged(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$ProvisioningItem;)V

    return-void

    .line 4754
    :cond_15
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$12;->sendConfigChangedIntent(ILjava/lang/String;)V

    return-void
.end method
