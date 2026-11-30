.class Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;
.super Landroid/content/BroadcastReceiver;
.source "CarrierKeyDownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/CarrierKeyDownloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 216
    iput-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 11

    .line 219
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 220
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    invoke-static {v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v0

    .line 221
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    invoke-static {v1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 222
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const v3, -0x28c4d364

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, -0x1

    if-eq v2, v3, :cond_48

    const v3, 0x31af1c32

    if-eq v2, v3, :cond_3e

    const v3, 0x4b3e7ee5    # 1.2484325E7f

    if-eq v2, v3, :cond_34

    goto :goto_52

    :cond_34
    const-string v2, "com.android.internal.telephony.ACTION_CARRIER_CERTIFICATE_DOWNLOAD"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_52

    move v2, v5

    goto :goto_53

    :cond_3e
    const-string v2, "android.intent.action.USER_UNLOCKED"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_52

    move v2, v4

    goto :goto_53

    :cond_48
    const-string v2, "com.android.internal.telephony.carrier_key_download_alarm"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_52

    move v2, v6

    goto :goto_53

    :cond_52
    :goto_52
    move v2, v7

    :goto_53
    if-eqz v2, :cond_cd

    if-eq v2, v5, :cond_a9

    if-eq v2, v4, :cond_5b

    goto/16 :goto_fb

    .line 244
    :cond_5b
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "device fully unlocked, isRequiredToHandleUnlock = "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    invoke-static {v1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->-$$Nest$fgetmIsRequiredToHandleUnlock(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)Z

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", slotIndex = "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "  hasActiveDataNetwork = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    invoke-static {v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->-$$Nest$fgetmConnectivityManager(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)Landroid/net/ConnectivityManager;

    move-result-object v0

    .line 247
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    if-eqz v0, :cond_8a

    goto :goto_8b

    :cond_8a
    move v5, v6

    :goto_8b
    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 244
    invoke-static {p1, p2}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->-$$Nest$mlogd(Lcom/android/internal/telephony/CarrierKeyDownloadManager;Ljava/lang/String;)V

    .line 248
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    invoke-static {p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->-$$Nest$fgetmIsRequiredToHandleUnlock(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)Z

    move-result p1

    if-eqz p1, :cond_fb

    .line 249
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    invoke-static {p1, v6}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->-$$Nest$fputmIsRequiredToHandleUnlock(Lcom/android/internal/telephony/CarrierKeyDownloadManager;Z)V

    .line 250
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_fb

    .line 235
    :cond_a9
    const-string v0, "phone"

    invoke-virtual {p2, v0, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-ne v1, p2, :cond_fb

    .line 237
    iget-object p2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Handling reset intent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->-$$Nest$mlogd(Lcom/android/internal/telephony/CarrierKeyDownloadManager;Ljava/lang/String;)V

    .line 238
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    invoke-virtual {p0, v6}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_fb

    .line 224
    :cond_cd
    const-string v1, "android.telephony.extra.SLOT_INDEX"

    invoke-virtual {p2, v1, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v0, :cond_fb

    .line 227
    iget-object p2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Handling key renewal alarm: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->-$$Nest$mlogd(Lcom/android/internal/telephony/CarrierKeyDownloadManager;Ljava/lang/String;)V

    .line 228
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result p1

    if-eqz p1, :cond_f6

    .line 229
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->updateSimOperator()V

    .line 231
    :cond_f6
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;->this$0:Lcom/android/internal/telephony/CarrierKeyDownloadManager;

    invoke-virtual {p0, v6}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_fb
    :goto_fb
    return-void
.end method
