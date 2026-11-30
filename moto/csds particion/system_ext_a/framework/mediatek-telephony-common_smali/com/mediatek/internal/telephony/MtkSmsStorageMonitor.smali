.class public Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;
.super Lcom/android/internal/telephony/SmsStorageMonitor;
.source "MtkSmsStorageMonitor.java"


# static fields
.field private static final blacklist EVENT_ME_FULL:I = 0x64

.field private static final blacklist TAG:Ljava/lang/String; = "MtkSmsStorageMonitor"


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;)V
    .registers 5
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 69
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsStorageMonitor;-><init>(Lcom/android/internal/telephony/Phone;)V

    .line 70
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;

    if-eqz v0, :cond_17

    .line 71
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 72
    .local v0, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    const/16 v1, 0x64

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->setOnMeSmsFull(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 74
    .end local v0    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    :cond_17
    return-void
.end method

.method private blacklist handleMeFull()V
    .registers 5

    .line 110
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.provider.Telephony.SMS_REJECTED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 111
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "result"

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 112
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 113
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v2, 0x1388

    invoke-virtual {v1, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 114
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.RECEIVE_SMS"

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 115
    return-void
.end method


# virtual methods
.method public blacklist dispose()V
    .registers 3

    .line 77
    const-string v0, "MtkSmsStorageMonitor"

    const-string v1, "disposed..."

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;

    if-eqz v0, :cond_18

    .line 79
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 80
    .local v0, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unSetOnMeSmsFull(Landroid/os/Handler;)V

    .line 82
    .end local v0    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    :cond_18
    invoke-super {p0}, Lcom/android/internal/telephony/SmsStorageMonitor;->dispose()V

    .line 83
    return-void
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 91
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_e

    .line 98
    invoke-super {p0, p1}, Lcom/android/internal/telephony/SmsStorageMonitor;->handleMessage(Landroid/os/Message;)V

    goto :goto_d

    .line 94
    :pswitch_9
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;->handleMeFull()V

    .line 95
    nop

    .line 101
    :goto_d
    return-void

    :pswitch_data_e
    .packed-switch 0x64
        :pswitch_9
    .end packed-switch
.end method
