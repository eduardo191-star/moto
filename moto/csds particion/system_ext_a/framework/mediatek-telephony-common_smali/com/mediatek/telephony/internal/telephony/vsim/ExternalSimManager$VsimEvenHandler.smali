.class public Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;
.super Landroid/os/Handler;
.source "ExternalSimManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "VsimEvenHandler"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;,
        Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$TimeOutTimerTask;
    }
.end annotation


# instance fields
.field private blacklist mEventHandlingThread:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

.field private blacklist mHasNotifyEnableEvnetToModem:Z

.field private blacklist mIsAkaOccupyRf:Z

.field private blacklist mIsMdWaitingResponse:[Z

.field private blacklist mIsSwitchRfSuccessful:Z

.field private blacklist mIsWaitingAuthRsp:[Z

.field private blacklist mLastDisableEventTime:J

.field private blacklist mNoResponseTimeOut:[I

.field private blacklist mNoResponseTimer:[Ljava/util/Timer;

.field private blacklist mTryResetModemRunnable:Ljava/lang/Runnable;

.field private blacklist mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

.field private blacklist mVsimRilIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

.field private blacklist mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

.field final synthetic blacklist this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmTryResetModemRunnable(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mTryResetModemRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWaitingEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;)[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mdispatchCallback(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->dispatchCallback(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetVsimSlotId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getVsimSlotId(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mretryIfRadioUnavailable(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->retryIfRadioUnavailable(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$msendNoResponseError(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendNoResponseError(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetDataStream(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->setDataStream(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mswitchModemCapability(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;I)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->switchModemCapability(I)Z

    move-result p0

    return p0
.end method

.method public constructor blacklist <init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)V
    .registers 8
    .param p1, "this$0"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1195
    iput-object p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1182
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    .line 1183
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimRilIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    .line 1184
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mHasNotifyEnableEvnetToModem:Z

    .line 1185
    iput-boolean v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsSwitchRfSuccessful:Z

    .line 1186
    iput-boolean v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsAkaOccupyRf:Z

    .line 1187
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsMdWaitingResponse:[Z

    .line 1188
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1189
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    .line 1190
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    .line 1191
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimeOut:[I

    .line 1192
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mEventHandlingThread:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    .line 1193
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mLastDisableEventTime:J

    .line 1302
    new-instance v2, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$1;

    invoke-direct {v2, p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$1;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;)V

    iput-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mTryResetModemRunnable:Ljava/lang/Runnable;

    .line 1196
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getSupportedModemCount()I

    move-result v2

    .line 1197
    .local v2, "simCount":I
    new-array v3, v2, [Z

    iput-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsMdWaitingResponse:[Z

    .line 1198
    new-array v3, v2, [Ljava/util/Timer;

    iput-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    .line 1199
    new-array v3, v2, [Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    iput-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1200
    new-array v3, v2, [Z

    iput-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    .line 1201
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimeOut:[I

    .line 1202
    new-array v3, v2, [Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    iput-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mEventHandlingThread:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    .line 1204
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_49
    if-ge v3, v2, :cond_68

    .line 1205
    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsMdWaitingResponse:[Z

    aput-boolean v1, v4, v3

    .line 1206
    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    aput-object v0, v4, v3

    .line 1207
    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    aput-object v0, v4, v3

    .line 1208
    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    aput-boolean v1, v4, v3

    .line 1209
    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimeOut:[I

    const/16 v5, 0x32c8

    aput v5, v4, v3

    .line 1210
    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mEventHandlingThread:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    aput-object v0, v4, v3

    .line 1204
    add-int/lit8 v3, v3, 0x1

    goto :goto_49

    .line 1212
    .end local v3    # "i":I
    :cond_68
    return-void
.end method

.method private blacklist changeRadioSetting(Z)V
    .registers 13
    .param p1, "turnOn"    # Z

    .line 1776
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v0

    .line 1777
    .local v0, "simCount":I
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v1

    if-eqz v1, :cond_aa

    const/4 v1, 0x2

    if-le v0, v1, :cond_aa

    .line 1778
    const-string v1, "vendor.gsm.prefered.rsim.slot"

    const/4 v2, -0x1

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1779
    .local v1, "rsim":I
    const-string v3, "vendor.gsm.prefered.aka.sim.slot"

    invoke-static {v3, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 1780
    .local v3, "akaSim":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1f
    if-ge v4, v0, :cond_aa

    .line 1781
    if-eq v2, v1, :cond_a6

    if-eq v4, v1, :cond_a6

    if-eq v2, v3, :cond_a6

    if-eq v4, v3, :cond_a6

    .line 1782
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubId(I)I

    move-result v5

    .line 1784
    .local v5, "subId":I
    nop

    .line 1785
    const-string v6, "phone"

    invoke-static {v6}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v6

    .line 1784
    invoke-static {v6}, Lcom/android/internal/telephony/ITelephony$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/telephony/ITelephony;

    move-result-object v6

    .line 1788
    .local v6, "telephony":Lcom/android/internal/telephony/ITelephony;
    const-string v7, "ExternalSimMgr"

    if-eqz v6, :cond_9c

    .line 1789
    const/4 v8, 0x0

    const/4 v9, 0x1

    if-nez p1, :cond_73

    :try_start_44
    iget-object v10, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v10}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmContext(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Landroid/content/Context;

    move-result-object v10

    .line 1790
    invoke-virtual {v10}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v10

    .line 1789
    invoke-interface {v6, v5, v10}, Lcom/android/internal/telephony/ITelephony;->isRadioOnForSubscriber(ILjava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_73

    .line 1791
    iget-object v10, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v10, v9}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fputmUserRadioOn(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;Z)V

    .line 1792
    invoke-interface {v6, v5, v8}, Lcom/android/internal/telephony/ITelephony;->setRadioForSubscriber(IZ)Z

    .line 1793
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "changeRadioSetting trun off radio subId:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a1

    .line 1794
    :cond_73
    if-ne v9, p1, :cond_a1

    iget-object v10, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v10}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmUserRadioOn(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Z

    move-result v10

    if-ne v10, v9, :cond_a1

    .line 1795
    iget-object v10, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v10, v8}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fputmUserRadioOn(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;Z)V

    .line 1796
    invoke-interface {v6, v5, v9}, Lcom/android/internal/telephony/ITelephony;->setRadioForSubscriber(IZ)Z

    .line 1797
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "changeRadioSetting trun on radio subId:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a1

    .line 1800
    :cond_9c
    const-string v8, "telephony is null"

    invoke-static {v7, v8}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a1
    .catch Landroid/os/RemoteException; {:try_start_44 .. :try_end_a1} :catch_a2

    .line 1804
    :cond_a1
    :goto_a1
    goto :goto_a6

    .line 1802
    :catch_a2
    move-exception v7

    .line 1803
    .local v7, "e":Landroid/os/RemoteException;
    invoke-virtual {v7}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1780
    .end local v5    # "subId":I
    .end local v6    # "telephony":Lcom/android/internal/telephony/ITelephony;
    .end local v7    # "e":Landroid/os/RemoteException;
    :cond_a6
    :goto_a6
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1f

    .line 1808
    .end local v1    # "rsim":I
    .end local v3    # "akaSim":I
    .end local v4    # "i":I
    :cond_aa
    return-void
.end method

.method private blacklist dispatchCallback(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V
    .registers 13
    .param p1, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 2363
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getMessageId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getLock(I)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 2366
    :try_start_9
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mEventHandlingThread:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    aget-object v1, v1, v2

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    .line 2367
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mEventHandlingThread:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v1, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;->setWaiting(Z)V

    .line 2371
    :cond_1f
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getMessageId()I

    move-result v1

    .line 2373
    .local v1, "msgId":I
    const-string v3, "ExternalSimMgr"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "VsimEvenHandler handleMessage["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "]: msgId["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] start"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2376
    const/16 v3, 0xca

    const/16 v4, 0x3ed

    const/16 v5, 0xc9

    const/4 v6, 0x1

    sparse-switch v1, :sswitch_data_2f2

    .line 2603
    const-string v2, "ExternalSimMgr"

    goto/16 :goto_2bb

    .line 2596
    :sswitch_5d
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmCi(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v3

    aget-object v2, v2, v3

    move-object v3, v2

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 2597
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v4

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getMessageId()I

    move-result v5

    .line 2598
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v6

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v7

    .line 2599
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getDataByReadOffest()[B

    move-result-object v8

    .line 2596
    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Lcom/mediatek/internal/telephony/MtkRIL;->sendVsimOperation(IIII[BLandroid/os/Message;)Z

    .line 2600
    goto/16 :goto_2c0

    .line 2591
    :sswitch_86
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmLock(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 2592
    goto/16 :goto_2c0

    .line 2526
    :sswitch_91
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    invoke-direct {p0, v6, p1, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->setMdWaitingFlag(ZLcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;I)V

    .line 2527
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v3

    aput-boolean v6, v2, v3

    .line 2528
    invoke-direct {p0, v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendRsimAuthProgressEvent(I)V

    .line 2532
    invoke-static {p1, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fputmMessageId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;I)V

    .line 2536
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    .line 2537
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    const-string v3, "vendor.gsm.external.sim.inserted"

    const-string v4, "0"

    .line 2536
    invoke-static {v2, v3, v4}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2541
    .local v2, "inserted":Ljava/lang/String;
    iget-boolean v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsSwitchRfSuccessful:Z

    if-ne v3, v6, :cond_d0

    .line 2542
    if-eqz v2, :cond_2c0

    .line 2543
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2c0

    const-string v3, "0"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c0

    .line 2544
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    invoke-virtual {v3, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;->writeEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    goto/16 :goto_2c0

    .line 2547
    :cond_d0
    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendNoResponseError(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    .line 2550
    goto/16 :goto_2c0

    .line 2573
    .end local v2    # "inserted":Ljava/lang/String;
    :sswitch_d5
    new-instance v3, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 2576
    const/4 v5, 0x2

    invoke-direct {p0, v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getVsimSlotId(I)I

    move-result v7

    shl-int v7, v6, v7

    invoke-direct {v3, v2, v4, v7}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    move-object v2, v3

    .line 2577
    .local v2, "abortEvent":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    invoke-direct {p0, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendNoResponseError(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    .line 2581
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    .line 2582
    invoke-direct {p0, v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getVsimSlotId(I)I

    move-result v3

    shl-int v3, v6, v3

    const-string v4, "vendor.gsm.external.sim.inserted"

    const-string v5, "0"

    .line 2581
    invoke-static {v3, v4, v5}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2585
    .local v3, "inserted":Ljava/lang/String;
    if-eqz v3, :cond_2c0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2c0

    const-string v4, "0"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2c0

    .line 2586
    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    invoke-virtual {v4, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;->writeEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    goto/16 :goto_2c0

    .line 2562
    .end local v2    # "abortEvent":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    .end local v3    # "inserted":Ljava/lang/String;
    :sswitch_10d
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    .line 2563
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    const-string v3, "vendor.gsm.external.sim.inserted"

    const-string v4, "0"

    .line 2562
    invoke-static {v2, v3, v4}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2566
    .local v2, "inserted":Ljava/lang/String;
    if-eqz v2, :cond_2c0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2c0

    const-string v3, "0"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c0

    .line 2567
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    invoke-virtual {v3, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;->writeEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    goto/16 :goto_2c0

    .line 2505
    .end local v2    # "inserted":Ljava/lang/String;
    :sswitch_133
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    .line 2506
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    const-string v3, "vendor.gsm.external.sim.inserted"

    const-string v4, "0"

    .line 2505
    invoke-static {v2, v3, v4}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2509
    .restart local v2    # "inserted":Ljava/lang/String;
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    if-eqz v3, :cond_2c0

    if-eqz v2, :cond_2c0

    .line 2510
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2c0

    const-string v3, "0"

    .line 2511
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c0

    .line 2512
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    invoke-virtual {v3, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;->writeEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    goto/16 :goto_2c0

    .line 2412
    .end local v2    # "inserted":Ljava/lang/String;
    :sswitch_15d
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    invoke-direct {p0, v6, p1, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->setMdWaitingFlag(ZLcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;I)V

    .line 2416
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    .line 2417
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    const-string v3, "vendor.gsm.external.sim.inserted"

    const-string v4, "0"

    .line 2416
    invoke-static {v2, v3, v4}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2420
    .restart local v2    # "inserted":Ljava/lang/String;
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    if-eqz v3, :cond_18e

    if-eqz v2, :cond_18e

    .line 2421
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_18e

    const-string v3, "0"

    .line 2422
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18e

    .line 2423
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    invoke-virtual {v3, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;->writeEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    goto/16 :goto_2c0

    .line 2425
    :cond_18e
    const-string v3, "ExternalSimMgr"

    const-string v4, "ignore UICC_APDU_REQUEST since vsim plug out."

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2426
    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendNoResponseError(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    .line 2428
    goto/16 :goto_2c0

    .line 2469
    .end local v2    # "inserted":Ljava/lang/String;
    :sswitch_19a
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    invoke-direct {p0, v6, p1, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->setMdWaitingFlag(ZLcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;I)V

    .line 2472
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    .line 2473
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    const-string v3, "vendor.gsm.external.sim.inserted"

    const-string v4, "0"

    .line 2472
    invoke-static {v2, v3, v4}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2476
    .restart local v2    # "inserted":Ljava/lang/String;
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    if-eqz v3, :cond_2c0

    if-eqz v2, :cond_2c0

    .line 2477
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2c0

    const-string v3, "0"

    .line 2478
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c0

    .line 2479
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    invoke-virtual {v3, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;->writeEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    goto/16 :goto_2c0

    .line 2398
    .end local v2    # "inserted":Ljava/lang/String;
    :sswitch_1cb
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v4

    .line 2399
    .local v4, "type":I
    if-eq v4, v5, :cond_1e2

    if-ne v4, v3, :cond_1d4

    goto :goto_1e2

    .line 2405
    :cond_1d4
    const/4 v2, 0x6

    if-ne v4, v2, :cond_2c0

    .line 2407
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmLock(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    goto/16 :goto_2c0

    .line 2402
    :cond_1e2
    :goto_1e2
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v3

    if-gez v3, :cond_1e9

    goto :goto_1ea

    :cond_1e9
    move v2, v6

    :goto_1ea
    iput-boolean v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsSwitchRfSuccessful:Z

    .line 2404
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmLock(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    goto/16 :goto_2c0

    .line 2385
    .end local v4    # "type":I
    :sswitch_1f7
    goto/16 :goto_2c0

    .line 2521
    :sswitch_1f9
    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->handleServiceStateRequest(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    .line 2522
    goto/16 :goto_2c0

    .line 2518
    :sswitch_1fe
    goto/16 :goto_2c0

    .line 2438
    :sswitch_200
    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v5

    aget-boolean v4, v4, v5

    if-ne v4, v6, :cond_215

    .line 2439
    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v5

    aput-boolean v2, v4, v5

    .line 2440
    invoke-direct {p0, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendRsimAuthProgressEvent(I)V

    .line 2444
    :cond_215
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getMdWaitingFlag(I)Z

    move-result v3

    if-eqz v3, :cond_2c0

    .line 2447
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->setMdWaitingFlag(ZI)V

    .line 2451
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    .line 2452
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    const-string v3, "vendor.gsm.external.sim.inserted"

    const-string v4, "0"

    .line 2451
    invoke-static {v2, v3, v4}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2455
    .restart local v2    # "inserted":Ljava/lang/String;
    if-eqz v2, :cond_26d

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_26d

    const-string v3, "0"

    .line 2456
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_26d

    .line 2458
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmCi(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v3

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v4

    aget-object v3, v3, v4

    move-object v4, v3

    check-cast v4, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 2459
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v5

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getMessageId()I

    move-result v6

    .line 2460
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v7

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v8

    .line 2461
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getDataByReadOffest()[B

    move-result-object v9

    .line 2458
    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v10}, Lcom/mediatek/internal/telephony/MtkRIL;->sendVsimOperation(IIII[BLandroid/os/Message;)Z

    goto :goto_274

    .line 2463
    :cond_26d
    const-string v3, "ExternalSimMgr"

    const-string v4, "ignore UICC_APDU_RESPONSE since vsim plug out."

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2465
    .end local v2    # "inserted":Ljava/lang/String;
    :goto_274
    goto :goto_2c0

    .line 2484
    :sswitch_275
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getMdWaitingFlag(I)Z

    move-result v3

    if-eqz v3, :cond_2c0

    .line 2491
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->setMdWaitingFlag(ZI)V

    .line 2494
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmCi(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v3

    aget-object v2, v2, v3

    move-object v3, v2

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 2495
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v4

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getMessageId()I

    move-result v5

    .line 2496
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v6

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v7

    .line 2497
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getDataByReadOffest()[B

    move-result-object v8

    .line 2494
    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Lcom/mediatek/internal/telephony/MtkRIL;->sendVsimOperation(IIII[BLandroid/os/Message;)Z

    goto :goto_2c0

    .line 2392
    :sswitch_2ae
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v2

    invoke-direct {p0, v2, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->handleEventRequest(ILcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    .line 2393
    goto :goto_2c0

    .line 2388
    :sswitch_2b6
    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->handleGetPlatformCapability(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    .line 2389
    goto :goto_2c0

    .line 2380
    :sswitch_2ba
    goto :goto_2c0

    .line 2603
    :goto_2bb
    const-string v3, "VsimEvenHandler handleMessage: default"

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2606
    :cond_2c0
    :goto_2c0
    const-string v2, "ExternalSimMgr"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "VsimEvenHandler handleMessage["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]: msgId["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "] end"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2608
    nop

    .end local v1    # "msgId":I
    monitor-exit v0

    .line 2609
    return-void

    .line 2608
    :catchall_2ef
    move-exception v1

    monitor-exit v0
    :try_end_2f1
    .catchall {:try_start_9 .. :try_end_2f1} :catchall_2ef

    throw v1

    :sswitch_data_2f2
    .sparse-switch
        0x1 -> :sswitch_2ba
        0x2 -> :sswitch_2b6
        0x3 -> :sswitch_2ae
        0x4 -> :sswitch_275
        0x5 -> :sswitch_200
        0x6 -> :sswitch_1fe
        0x7 -> :sswitch_1f9
        0x8 -> :sswitch_1f7
        0x3eb -> :sswitch_1cb
        0x3ec -> :sswitch_19a
        0x3ed -> :sswitch_15d
        0x3ee -> :sswitch_133
        0x3f1 -> :sswitch_10d
        0x3f2 -> :sswitch_d5
        0x3f3 -> :sswitch_133
        0x3f4 -> :sswitch_133
        0x7d1 -> :sswitch_91
        0x7d2 -> :sswitch_86
        0x1389 -> :sswitch_5d
    .end sparse-switch
.end method

.method private blacklist getLock(I)Ljava/lang/Object;
    .registers 3
    .param p1, "msgId"    # I

    .line 2348
    sparse-switch p1, :sswitch_data_12

    .line 2357
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmLock(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 2355
    :sswitch_a
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmLock(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_12
    .sparse-switch
        0x3 -> :sswitch_a
        0x3eb -> :sswitch_a
        0x3f1 -> :sswitch_a
        0x3f2 -> :sswitch_a
        0x7d1 -> :sswitch_a
        0x7d2 -> :sswitch_a
    .end sparse-switch
.end method

.method private blacklist getMdWaitingFlag(I)Z
    .registers 4
    .param p1, "slotId"    # I

    .line 1665
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getMdWaitingFlag["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsMdWaitingResponse:[Z

    aget-boolean v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ExternalSimMgr"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1666
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsMdWaitingResponse:[Z

    aget-boolean v0, v0, p1

    return v0
.end method

.method private blacklist getRspMessageId(I)I
    .registers 4
    .param p1, "requestMsgId"    # I

    .line 1254
    sparse-switch p1, :sswitch_data_38

    .line 1273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getRspMessageId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "no support."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ExternalSimMgr"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1276
    const/4 v0, -0x1

    return v0

    .line 1267
    :sswitch_23
    const/4 v0, 0x6

    return v0

    .line 1265
    :sswitch_25
    const/4 v0, 0x5

    return v0

    .line 1262
    :sswitch_27
    const/4 v0, 0x4

    return v0

    .line 1271
    :sswitch_29
    const/16 v0, 0x3f0

    return v0

    .line 1269
    :sswitch_2c
    const/16 v0, 0x3ef

    return v0

    .line 1258
    :sswitch_2f
    const/16 v0, 0x3eb

    return v0

    .line 1260
    :sswitch_32
    const/16 v0, 0x3ea

    return v0

    .line 1256
    :sswitch_35
    const/16 v0, 0x3e9

    return v0

    :sswitch_data_38
    .sparse-switch
        0x1 -> :sswitch_35
        0x2 -> :sswitch_32
        0x3 -> :sswitch_2f
        0x7 -> :sswitch_2c
        0x8 -> :sswitch_29
        0x3ec -> :sswitch_27
        0x3ed -> :sswitch_25
        0x3ee -> :sswitch_23
        0x7d1 -> :sswitch_25
    .end sparse-switch
.end method

.method private blacklist getVsimSlotId(I)I
    .registers 7
    .param p1, "simType"    # I

    .line 1472
    const/4 v0, -0x1

    packed-switch p1, :pswitch_data_64

    .line 1484
    const/4 v1, 0x0

    .local v1, "i":I
    goto :goto_20

    .line 1474
    .end local v1    # "i":I
    :pswitch_6
    const-string v1, "vendor.gsm.prefered.aka.sim.slot"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1475
    .local v1, "akaSim":I
    if-ne v1, v0, :cond_12

    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$sfgetsPreferedAkaSlot()I

    move-result v1

    .line 1476
    :cond_12
    return v1

    .line 1479
    .end local v1    # "akaSim":I
    :pswitch_13
    const-string v1, "vendor.gsm.prefered.rsim.slot"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1480
    .local v1, "rSim":I
    if-ne v1, v0, :cond_1f

    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$sfgetsPreferedRsimSlot()I

    move-result v1

    .line 1481
    :cond_1f
    return v1

    .line 1484
    .local v1, "i":I
    :goto_20
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v2

    if-ge v1, v2, :cond_62

    .line 1485
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    const-string v2, "vendor.gsm.external.sim.enabled"

    const-string v3, "0"

    invoke-static {v1, v2, v3}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1487
    .local v2, "enable":Ljava/lang/String;
    if-eqz v2, :cond_5f

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_5f

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5f

    .line 1488
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    const-string v4, "vendor.gsm.external.sim.inserted"

    invoke-static {v1, v4, v3}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1490
    .local v3, "inserted":Ljava/lang/String;
    if-eqz v3, :cond_5f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_5f

    .line 1491
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5f

    .line 1492
    return v1

    .line 1484
    .end local v2    # "enable":Ljava/lang/String;
    .end local v3    # "inserted":Ljava/lang/String;
    :cond_5f
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 1499
    .end local v1    # "i":I
    :cond_62
    return v0

    nop

    :pswitch_data_64
    .packed-switch 0x2
        :pswitch_13
        :pswitch_6
    .end packed-switch
.end method

.method private blacklist handleEventRequest(ILcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V
    .registers 23
    .param p1, "type"    # I
    .param p2, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1811
    move-object/from16 v7, p0

    move/from16 v8, p1

    move-object/from16 v9, p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "VsimEvenHandler eventHandlerByType: type["

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] start"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v11, "ExternalSimMgr"

    invoke-static {v11, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1814
    invoke-virtual/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v12

    .line 1816
    .local v12, "slotId":I
    invoke-virtual/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v13

    .line 1818
    .local v13, "simType":I
    const/4 v0, 0x0

    .line 1820
    .local v0, "result":I
    const/4 v14, -0x1

    .line 1822
    .local v14, "newSlotId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "VsimEvenHandler First slotId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", simType:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1824
    const-string v15, "] end"

    if-nez v0, :cond_489

    if-ltz v12, :cond_489

    .line 1825
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v1

    if-ge v12, v1, :cond_486

    .line 1826
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->ignoreGetSimStatus()Z

    move-result v1

    if-nez v1, :cond_483

    .line 1827
    const-string v2, "Reset PREFERED_AKA_SIM_SLOT"

    const-string v3, "vendor.gsm.prefered.aka.sim.slot"

    const-string v6, "1"

    const-string v4, "vendor.gsm.disable.sim.dialog"

    const-string v1, "0"

    const/4 v5, 0x2

    sparse-switch v8, :sswitch_data_4ce

    .line 2123
    move/from16 v18, v14

    .end local v14    # "newSlotId":I
    .local v18, "newSlotId":I
    const/4 v0, -0x1

    .line 2124
    const-string v1, "VsimEvenHandler invalid event id."

    invoke-static {v11, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2125
    goto/16 :goto_493

    .line 2118
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :sswitch_82
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move/from16 v4, p1

    move v5, v13

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 2119
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2120
    return-void

    .line 2008
    :sswitch_a9
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move/from16 v4, p1

    move/from16 v18, v14

    const/4 v14, -0x1

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    move v5, v13

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 2009
    goto/16 :goto_491

    .line 2106
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :sswitch_bc
    move/from16 v18, v14

    const/4 v14, -0x1

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    invoke-static {v4, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 2109
    goto/16 :goto_491

    .line 2112
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :sswitch_c4
    move/from16 v18, v14

    const/4 v14, -0x1

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    invoke-static {v4, v6}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 2115
    goto/16 :goto_491

    .line 2101
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :sswitch_cc
    move/from16 v18, v14

    const/4 v14, -0x1

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    iget-object v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimeOut:[I

    mul-int/lit16 v2, v13, 0x3e8

    aput v2, v1, v12

    .line 2102
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move/from16 v4, p1

    move v5, v13

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 2103
    goto/16 :goto_491

    .line 2082
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :sswitch_e5
    move/from16 v18, v14

    const/4 v14, -0x1

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    const/4 v1, 0x3

    if-ne v13, v1, :cond_f9

    .line 2083
    invoke-static {v3, v14}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 2084
    .local v1, "akaSim":I
    if-eq v1, v14, :cond_f5

    .line 2085
    const/4 v3, 0x0

    invoke-direct {v7, v1, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendActiveAkaSimEvent(IZ)V

    .line 2089
    :cond_f5
    invoke-static {v11, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .end local v1    # "akaSim":I
    goto :goto_11b

    .line 2090
    :cond_f9
    if-ne v13, v5, :cond_11b

    .line 2091
    const-string v1, "vendor.gsm.prefered.rsim.slot"

    invoke-static {v1, v14}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 2092
    .local v6, "rSim":I
    if-eq v6, v14, :cond_117

    .line 2093
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move/from16 v4, p1

    move v5, v13

    move/from16 v17, v6

    .end local v6    # "rSim":I
    .local v17, "rSim":I
    move-object/from16 v6, v16

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    goto :goto_119

    .line 2092
    .end local v17    # "rSim":I
    .restart local v6    # "rSim":I
    :cond_117
    move/from16 v17, v6

    .line 2096
    .end local v6    # "rSim":I
    :goto_119
    goto/16 :goto_491

    .line 2090
    :cond_11b
    :goto_11b
    goto/16 :goto_491

    .line 2012
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :sswitch_11d
    move/from16 v18, v14

    const/4 v14, -0x1

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    if-ne v13, v5, :cond_20c

    .line 2013
    invoke-direct {v7, v9}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->retryIfCapabilitySwitching(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v1

    .line 2015
    .end local v0    # "result":I
    .local v1, "result":I
    if-gez v1, :cond_12d

    move v0, v1

    move/from16 v14, v18

    goto/16 :goto_493

    .line 2018
    :cond_12d
    :try_start_12d
    const-string v0, "VsimEvenHandler isCapabilitySwitching: false."

    invoke-static {v11, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2019
    invoke-static {v12}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$sfputsPreferedRsimSlot(I)V

    .line 2020
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v0

    invoke-direct {v7, v12, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendSetRsimMappingInfoSync(II)I

    move-result v0
    :try_end_13d
    .catch Ljava/lang/InterruptedException; {:try_start_12d .. :try_end_13d} :catch_1fd

    move v6, v0

    .line 2022
    .end local v1    # "result":I
    .local v6, "result":I
    :try_start_13e
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v0

    .line 2023
    .local v0, "mainPhoneId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "VsimEvenHandler sendSetRsimMappingInfoSync result:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "mainPhoneId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2025
    if-ltz v6, :cond_1ee

    if-ne v0, v12, :cond_16a

    move/from16 v17, v6

    goto/16 :goto_1f0

    .line 2027
    :cond_16a
    iget-object v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    const/4 v5, 0x1

    invoke-static {v1, v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fputmSetCapabilityDone(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;I)V

    .line 2028
    invoke-direct {v7, v12}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->switchModemCapability(I)Z

    move-result v1
    :try_end_174
    .catch Ljava/lang/InterruptedException; {:try_start_13e .. :try_end_174} :catch_1f6

    if-nez v1, :cond_19b

    .line 2029
    :try_start_176
    iget-object v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    const/4 v4, 0x0

    invoke-static {v1, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fputmSetCapabilityDone(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;I)V

    .line 2030
    invoke-static {v14}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$sfputsPreferedRsimSlot(I)V

    .line 2031
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3
    :try_end_183
    .catch Ljava/lang/InterruptedException; {:try_start_176 .. :try_end_183} :catch_198

    const/4 v4, 0x7

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move v14, v5

    move v5, v13

    move/from16 v17, v6

    .end local v6    # "result":I
    .local v17, "result":I
    move-object/from16 v6, v16

    :try_start_18f
    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 2034
    const/4 v1, -0x2

    .line 2037
    .end local v17    # "result":I
    .restart local v1    # "result":I
    move v0, v1

    move/from16 v14, v18

    goto/16 :goto_493

    .line 2057
    .end local v0    # "mainPhoneId":I
    .end local v1    # "result":I
    .restart local v6    # "result":I
    :catch_198
    move-exception v0

    move v14, v5

    goto :goto_1f7

    .line 2040
    .restart local v0    # "mainPhoneId":I
    :cond_19b
    move v14, v5

    move/from16 v17, v6

    const/4 v4, 0x0

    .end local v6    # "result":I
    .restart local v17    # "result":I
    iget-object v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmSetCapabilityDone(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)I

    move-result v1

    if-ne v1, v14, :cond_1b5

    .line 2041
    const-string v1, "VsimEvenHandler before mLock.wait"

    invoke-static {v11, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2042
    iget-object v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmLock(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 2045
    :cond_1b5
    const-string v1, "VsimEvenHandler after mLock.wait"

    invoke-static {v11, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2047
    iget-object v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmSetCapabilityDone(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1dd

    .line 2048
    const/4 v1, -0x1

    invoke-static {v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$sfputsPreferedRsimSlot(I)V

    .line 2049
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3

    const/4 v5, 0x7

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move/from16 v16, v4

    move v4, v5

    move/from16 v14, v16

    move v5, v13

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 2052
    const/4 v1, -0x2

    move/from16 v17, v1

    .end local v17    # "result":I
    .restart local v1    # "result":I
    goto :goto_1de

    .line 2047
    .end local v1    # "result":I
    .restart local v17    # "result":I
    :cond_1dd
    move v14, v4

    .line 2056
    :goto_1de
    iget-object v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v1, v14}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fputmSetCapabilityDone(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;I)V
    :try_end_1e3
    .catch Ljava/lang/InterruptedException; {:try_start_18f .. :try_end_1e3} :catch_1e9

    .line 2059
    .end local v0    # "mainPhoneId":I
    move/from16 v0, v17

    move/from16 v14, v18

    goto/16 :goto_493

    .line 2057
    :catch_1e9
    move-exception v0

    move-object v1, v0

    move/from16 v0, v17

    goto :goto_203

    .line 2025
    .end local v17    # "result":I
    .restart local v0    # "mainPhoneId":I
    .restart local v6    # "result":I
    :cond_1ee
    move/from16 v17, v6

    .end local v6    # "result":I
    .restart local v17    # "result":I
    :goto_1f0
    move/from16 v0, v17

    move/from16 v14, v18

    goto/16 :goto_493

    .line 2057
    .end local v0    # "mainPhoneId":I
    .end local v17    # "result":I
    .restart local v6    # "result":I
    :catch_1f6
    move-exception v0

    :goto_1f7
    move/from16 v17, v6

    move-object v1, v0

    move/from16 v0, v17

    .end local v6    # "result":I
    .restart local v17    # "result":I
    goto :goto_203

    .end local v17    # "result":I
    .restart local v1    # "result":I
    :catch_1fd
    move-exception v0

    move/from16 v19, v1

    move-object v1, v0

    move/from16 v0, v19

    .line 2058
    .local v0, "result":I
    .local v1, "e":Ljava/lang/InterruptedException;
    :goto_203
    const-string v2, "VsimEvenHandler InterruptedException."

    invoke-static {v11, v2}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2059
    .end local v1    # "e":Ljava/lang/InterruptedException;
    move/from16 v14, v18

    goto/16 :goto_493

    .line 2060
    :cond_20c
    const/4 v14, 0x0

    const/4 v1, 0x3

    if-ne v13, v1, :cond_236

    .line 2061
    if-ltz v12, :cond_222

    .line 2062
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v1

    if-ge v12, v1, :cond_222

    .line 2064
    const/4 v1, 0x1

    invoke-direct {v7, v12, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendActiveAkaSimEvent(IZ)V

    goto/16 :goto_491

    .line 2067
    :cond_222
    const/4 v1, -0x1

    invoke-static {v3, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2068
    .local v3, "akaSim":I
    if-eq v3, v1, :cond_22f

    .line 2069
    move v1, v3

    .line 2070
    .end local v18    # "newSlotId":I
    .local v1, "newSlotId":I
    invoke-direct {v7, v3, v14}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendActiveAkaSimEvent(IZ)V

    move v14, v1

    goto :goto_231

    .line 2068
    .end local v1    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    :cond_22f
    move/from16 v14, v18

    .line 2073
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :goto_231
    invoke-static {v11, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2074
    .end local v3    # "akaSim":I
    goto/16 :goto_493

    .line 2076
    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    :cond_236
    const/4 v0, -0x1

    .line 2078
    move/from16 v14, v18

    goto/16 :goto_493

    .line 2004
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :sswitch_23b
    move/from16 v18, v14

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move/from16 v4, p1

    move v5, v13

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 2005
    goto/16 :goto_491

    .line 1934
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :sswitch_24d
    move/from16 v18, v14

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    invoke-direct {v7, v9}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->retryIfCapabilitySwitching(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v14

    .line 1936
    .end local v0    # "result":I
    .local v14, "result":I
    if-gez v14, :cond_259

    move/from16 v16, v14

    goto/16 :goto_305

    .line 1944
    :cond_259
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v0

    if-nez v0, :cond_265

    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isSupportVsimHotPlugOut()Z

    move-result v0

    if-eqz v0, :cond_29d

    .line 1945
    :cond_265
    const/4 v0, 0x6

    .line 1946
    .local v0, "state":I
    const/4 v1, 0x0

    move v2, v1

    move v1, v0

    .line 1949
    .end local v0    # "state":I
    .local v1, "state":I
    .local v2, "timeOut":I
    :cond_269
    const-wide/16 v3, 0xc8

    :try_start_26b
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_26e
    .catch Ljava/lang/InterruptedException; {:try_start_26b .. :try_end_26e} :catch_271

    .line 1950
    add-int/lit16 v2, v2, 0xc8

    .line 1953
    goto :goto_277

    .line 1951
    :catch_271
    move-exception v0

    move-object v3, v0

    move-object v0, v3

    .line 1952
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 1954
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_277
    invoke-static {v12}, Landroid/telephony/TelephonyManager;->getSimStateForSlotIndex(I)I

    move-result v1

    .line 1955
    const/4 v3, 0x1

    if-eq v1, v3, :cond_287

    const/4 v0, 0x6

    if-eq v1, v0, :cond_287

    if-eqz v1, :cond_287

    const/16 v3, 0x4e20

    if-lt v2, v3, :cond_269

    .line 1959
    :cond_287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "VsimEvenHandler REQUEST_TYPE_PLUG_IN state: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1963
    .end local v1    # "state":I
    .end local v2    # "timeOut":I
    :cond_29d
    const-string v0, "VsimEvenHandler no need to do capablity switch"

    invoke-static {v11, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1967
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3

    const/4 v0, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move/from16 v16, v14

    const/4 v14, 0x0

    .end local v14    # "result":I
    .local v16, "result":I
    move/from16 v4, p1

    move v14, v5

    move v5, v13

    move-object v14, v6

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 1970
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v0

    if-nez v0, :cond_2d4

    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isSupportVsimHotPlugOut()Z

    move-result v0

    if-eqz v0, :cond_2c3

    goto :goto_2d4

    .line 1982
    :cond_2c3
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->getInstance()Lcom/mediatek/internal/telephony/RadioManager;

    move-result-object v0

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/RadioManager;->setSilentRebootPropertyForAllModem(Ljava/lang/String;)V

    .line 1985
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 1986
    .local v0, "uiccCtrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->resetRadioForVsim()V

    .line 1988
    .end local v0    # "uiccCtrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    goto :goto_305

    .line 1971
    :cond_2d4
    :goto_2d4
    const/4 v1, 0x2

    if-ne v13, v1, :cond_300

    .line 1973
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    .line 1974
    .local v0, "ctrl":Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    invoke-virtual {v0, v12}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubId(I)I

    move-result v1

    .line 1975
    .local v1, "subId":I
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    .line 1976
    invoke-static {}, Lcom/android/internal/telephony/RadioConfig;->getInstance()Lcom/android/internal/telephony/RadioConfig;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v12, v3}, Lcom/android/internal/telephony/RadioConfig;->setPreferredDataModem(ILandroid/os/Message;)V

    .line 1977
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "VSIM set default data to subId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1980
    .end local v0    # "ctrl":Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .end local v1    # "subId":I
    :cond_300
    const-string v0, "VSIM allow to enable without reset modem"

    invoke-static {v11, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2134
    .end local v16    # "result":I
    .restart local v14    # "result":I
    :goto_305
    move/from16 v0, v16

    move/from16 v14, v18

    .end local v14    # "result":I
    .restart local v16    # "result":I
    goto/16 :goto_493

    .line 1993
    .end local v16    # "result":I
    .end local v18    # "newSlotId":I
    .local v0, "result":I
    .local v14, "newSlotId":I
    :sswitch_30b
    move/from16 v18, v14

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    iget-object v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    aget-object v1, v1, v12

    if-eqz v1, :cond_31a

    .line 1994
    iget-object v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    aget-object v1, v1, v12

    invoke-direct {v7, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendNoResponseError(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    .line 2000
    :cond_31a
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move/from16 v4, p1

    move v5, v13

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 2001
    goto/16 :goto_491

    .line 1867
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :sswitch_32a
    move/from16 v18, v14

    move-object v14, v6

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    const-string v2, "vendor.gsm.external.sim.enabled"

    invoke-static {v12, v2, v1}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1870
    .local v6, "enabled":Ljava/lang/String;
    if-eqz v6, :cond_408

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_408

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_348

    move-object/from16 v17, v6

    goto/16 :goto_40a

    .line 1876
    :cond_348
    invoke-direct {v7, v9}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->retryIfCapabilitySwitching(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v0

    .line 1878
    if-gez v0, :cond_350

    goto/16 :goto_491

    .line 1882
    :cond_350
    iget-object v2, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    aget-object v2, v2, v12

    if-eqz v2, :cond_35d

    .line 1883
    iget-object v2, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    aget-object v2, v2, v12

    invoke-direct {v7, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendNoResponseError(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    .line 1887
    :cond_35d
    invoke-direct {v7, v9}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendPlugOutEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    .line 1890
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v2

    if-nez v2, :cond_36c

    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isSupportVsimHotPlugOut()Z

    move-result v2

    if-eqz v2, :cond_371

    .line 1891
    :cond_36c
    const/16 v2, 0x4e20

    invoke-direct {v7, v12, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->waitSimPlugOut(II)V

    .line 1893
    :cond_371
    const/4 v2, 0x2

    invoke-direct {v7, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getVsimSlotId(I)I

    move-result v2

    if-ne v2, v12, :cond_382

    .line 1894
    const/4 v2, -0x1

    invoke-static {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$sfputsPreferedRsimSlot(I)V

    .line 1895
    invoke-static {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$sfputsPreferedAkaSlot(I)V

    .line 1896
    invoke-static {v4, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1901
    :cond_382
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move/from16 v4, p1

    move v5, v13

    move-object/from16 v17, v6

    .end local v6    # "enabled":Ljava/lang/String;
    .local v17, "enabled":Ljava/lang/String;
    move-object/from16 v6, v16

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 1903
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mLastDisableEventTime:J

    .line 1905
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v1

    if-nez v1, :cond_3be

    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isSupportVsimHotPlugOut()Z

    move-result v1

    if-eqz v1, :cond_3a8

    goto :goto_3be

    .line 1919
    :cond_3a8
    iget-object v1, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v1, v12}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$mwaitRildSetDisabledProperty(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;I)V

    .line 1920
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->getInstance()Lcom/mediatek/internal/telephony/RadioManager;

    move-result-object v1

    invoke-virtual {v1, v14}, Lcom/mediatek/internal/telephony/RadioManager;->setSilentRebootPropertyForAllModem(Ljava/lang/String;)V

    .line 1922
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 1923
    .local v1, "uiccCtrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->resetRadioForVsim()V

    goto :goto_3f6

    .line 1909
    .end local v1    # "uiccCtrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    :cond_3be
    :goto_3be
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v1

    .line 1911
    .local v1, "ctrl":Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v2

    .line 1912
    .local v2, "defaultDataSub":I
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result v3

    .line 1913
    .local v3, "defaultPhoneId":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "defaultDataSub="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", defaultPhone="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " when disabling VSIM"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1915
    if-eq v3, v12, :cond_3f5

    .line 1916
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    .line 1918
    .end local v1    # "ctrl":Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .end local v2    # "defaultDataSub":I
    .end local v3    # "defaultPhoneId":I
    :cond_3f5
    nop

    .line 1927
    :goto_3f6
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isSupportVsimHotPlugOut()Z

    move-result v1

    if-eqz v1, :cond_491

    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v1

    if-nez v1, :cond_491

    .line 1928
    const/4 v1, 0x1

    invoke-direct {v7, v9, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendHotPlugEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;Z)V

    goto/16 :goto_491

    .line 1870
    .end local v17    # "enabled":Ljava/lang/String;
    .restart local v6    # "enabled":Ljava/lang/String;
    :cond_408
    move-object/from16 v17, v6

    .line 1871
    .end local v6    # "enabled":Ljava/lang/String;
    .restart local v17    # "enabled":Ljava/lang/String;
    :goto_40a
    const-string v1, "VsimEvenHandler didn\'t not enabled before."

    invoke-static {v11, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1872
    goto/16 :goto_491

    .line 1831
    .end local v17    # "enabled":Ljava/lang/String;
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :sswitch_411
    move/from16 v18, v14

    const/4 v1, 0x0

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    invoke-direct {v7, v9}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->retryIfRadioUnavailable(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v0

    .line 1832
    if-gez v0, :cond_41e

    move/from16 v14, v18

    goto/16 :goto_493

    .line 1834
    :cond_41e
    invoke-direct {v7, v9}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->retryIfCapabilitySwitching(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v0

    .line 1836
    if-gez v0, :cond_426

    goto/16 :goto_491

    .line 1840
    :cond_426
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v14

    .line 1841
    .local v14, "ctrl":Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    invoke-virtual {v14, v12}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubId(I)I

    move-result v6

    .line 1843
    .local v6, "subId":I
    const/4 v2, 0x2

    if-ne v13, v2, :cond_45b

    .line 1844
    invoke-virtual {v14, v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    .line 1845
    invoke-static {}, Lcom/android/internal/telephony/RadioConfig;->getInstance()Lcom/android/internal/telephony/RadioConfig;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v12, v3}, Lcom/android/internal/telephony/RadioConfig;->setPreferredDataModem(ILandroid/os/Message;)V

    .line 1847
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v2

    if-eqz v2, :cond_445

    .line 1848
    invoke-static {v12}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$sfputsPreferedRsimSlot(I)V

    .line 1851
    :cond_445
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "VsimEvenHandler set default data to subId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1855
    :cond_45b
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isSupportVsimHotPlugOut()Z

    move-result v2

    if-eqz v2, :cond_46f

    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v2

    if-nez v2, :cond_46f

    .line 1856
    invoke-direct {v7, v9, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendHotPlugEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;Z)V

    .line 1857
    const/16 v1, 0x7d0

    invoke-direct {v7, v12, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->waitSimPlugOut(II)V

    .line 1861
    :cond_46f
    invoke-static/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v3

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move v2, v12

    move/from16 v4, p1

    move v5, v13

    move/from16 v17, v6

    .end local v6    # "subId":I
    .local v17, "subId":I
    move-object/from16 v6, v16

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 1863
    goto :goto_491

    .line 1826
    .end local v17    # "subId":I
    .end local v18    # "newSlotId":I
    .local v14, "newSlotId":I
    :cond_483
    move/from16 v18, v14

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    goto :goto_48b

    .line 1825
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :cond_486
    move/from16 v18, v14

    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    goto :goto_48b

    .line 1824
    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :cond_489
    move/from16 v18, v14

    .line 2129
    .end local v14    # "newSlotId":I
    .restart local v18    # "newSlotId":I
    :goto_48b
    if-nez v0, :cond_491

    .line 2130
    const/4 v0, -0x1

    move/from16 v14, v18

    goto :goto_493

    .line 2134
    :cond_491
    :goto_491
    move/from16 v14, v18

    .end local v18    # "newSlotId":I
    .restart local v14    # "newSlotId":I
    :goto_493
    new-instance v1, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 2135
    invoke-virtual/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v2

    .line 2137
    const/4 v3, -0x1

    if-ne v14, v3, :cond_4a1

    invoke-virtual/range {p2 .. p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getSlotBitMask()I

    move-result v3

    goto :goto_4a3

    :cond_4a1
    const/4 v3, 0x1

    shl-int/2addr v3, v14

    :goto_4a3
    const/16 v4, 0x3eb

    invoke-direct {v1, v2, v4, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 2138
    .local v1, "eventResponse":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    invoke-virtual {v1, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2140
    iget-object v2, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    if-eqz v2, :cond_4b4

    .line 2141
    iget-object v2, v7, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    invoke-virtual {v2, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;->writeEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    .line 2144
    :cond_4b4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2145
    return-void

    nop

    :sswitch_data_4ce
    .sparse-switch
        0x1 -> :sswitch_411
        0x2 -> :sswitch_32a
        0x3 -> :sswitch_30b
        0x4 -> :sswitch_24d
        0x5 -> :sswitch_23b
        0x6 -> :sswitch_11d
        0x7 -> :sswitch_e5
        0x8 -> :sswitch_cc
        0x9 -> :sswitch_c4
        0xa -> :sswitch_bc
        0xb -> :sswitch_a9
        0xcc -> :sswitch_82
    .end sparse-switch
.end method

.method private blacklist handleGetPlatformCapability(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V
    .registers 15
    .param p1, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 2180
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v0

    .line 2181
    .local v0, "eventId":I
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v1

    .line 2183
    .local v1, "simType":I
    new-instance v2, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 2184
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v3

    .line 2186
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getSlotBitMask()I

    move-result v4

    const/16 v5, 0x3ea

    invoke-direct {v2, v3, v5, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 2188
    .local v2, "response":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2191
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getMultiSimConfiguration()Landroid/telephony/TelephonyManager$MultiSimVariants;

    move-result-object v4

    .line 2192
    .local v4, "config":Landroid/telephony/TelephonyManager$MultiSimVariants;
    sget-object v5, Landroid/telephony/TelephonyManager$MultiSimVariants;->DSDS:Landroid/telephony/TelephonyManager$MultiSimVariants;

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-ne v4, v5, :cond_2d

    .line 2193
    invoke-virtual {v2, v7}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    goto :goto_41

    .line 2194
    :cond_2d
    sget-object v5, Landroid/telephony/TelephonyManager$MultiSimVariants;->DSDA:Landroid/telephony/TelephonyManager$MultiSimVariants;

    if-ne v4, v5, :cond_35

    .line 2195
    invoke-virtual {v2, v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    goto :goto_41

    .line 2196
    :cond_35
    sget-object v5, Landroid/telephony/TelephonyManager$MultiSimVariants;->TSTS:Landroid/telephony/TelephonyManager$MultiSimVariants;

    if-ne v4, v5, :cond_3e

    .line 2197
    const/4 v5, 0x3

    invoke-virtual {v2, v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    goto :goto_41

    .line 2199
    :cond_3e
    invoke-virtual {v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2203
    :goto_41
    const-string v5, "ro.vendor.mtk_external_sim_support"

    invoke-static {v5, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-lez v5, :cond_56

    .line 2204
    const/4 v5, 0x3

    .line 2208
    .local v5, "mDefaultSupportVersion":I
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v8

    if-eqz v8, :cond_52

    .line 2209
    or-int/lit8 v5, v5, 0x4

    .line 2212
    :cond_52
    invoke-virtual {v2, v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2213
    .end local v5    # "mDefaultSupportVersion":I
    goto :goto_59

    .line 2214
    :cond_56
    invoke-virtual {v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2221
    :goto_59
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v5

    .line 2223
    .local v5, "simCount":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleGetPlatformCapability simType: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", simCount: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "ExternalSimMgr"

    invoke-static {v9, v8}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2226
    if-ne v1, v7, :cond_a6

    .line 2228
    const-string v3, "vendor.gsm.prefered.rsim.slot"

    const/4 v8, -0x1

    invoke-static {v3, v8}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2229
    .local v3, "rsimSlot":I
    if-ne v3, v8, :cond_95

    .line 2231
    shl-int v6, v7, v5

    sub-int/2addr v6, v7

    invoke-virtual {v2, v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    goto :goto_a4

    .line 2238
    :cond_95
    if-eq v3, v7, :cond_a1

    const/4 v8, 0x4

    if-ne v3, v8, :cond_9b

    goto :goto_a1

    .line 2240
    :cond_9b
    if-ne v3, v6, :cond_a4

    .line 2241
    invoke-virtual {v2, v7}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    goto :goto_a4

    .line 2239
    :cond_a1
    :goto_a1
    invoke-virtual {v2, v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2244
    .end local v3    # "rsimSlot":I
    :cond_a4
    :goto_a4
    goto/16 :goto_13f

    .line 2246
    :cond_a6
    sget-object v6, Landroid/telephony/TelephonyManager$MultiSimVariants;->DSDA:Landroid/telephony/TelephonyManager$MultiSimVariants;

    if-ne v4, v6, :cond_114

    .line 2248
    const/4 v6, 0x0

    .line 2249
    .local v6, "isCdmaCard":I
    const/4 v8, 0x0

    .line 2251
    .local v8, "isHasCard":I
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_ad
    if-ge v10, v5, :cond_e0

    .line 2252
    sget-object v11, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

    aget-object v11, v11, v10

    const-string v12, ""

    invoke-static {v11, v12}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 2253
    .local v11, "cardType":Ljava/lang/String;
    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_c2

    .line 2254
    shl-int v12, v7, v10

    or-int/2addr v8, v12

    .line 2257
    :cond_c2
    const-string v12, "CSIM"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_da

    .line 2258
    const-string v12, "RUIM"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_da

    const-string v12, "UIM"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_dd

    .line 2259
    :cond_da
    shl-int v12, v7, v10

    or-int/2addr v6, v12

    .line 2251
    .end local v11    # "cardType":Ljava/lang/String;
    :cond_dd
    add-int/lit8 v10, v10, 0x1

    goto :goto_ad

    .line 2263
    .end local v10    # "i":I
    :cond_e0
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "handleGetPlatformCapability isCdmaCard: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", isHasCard: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2266
    if-nez v8, :cond_106

    .line 2268
    invoke-virtual {v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    goto :goto_113

    .line 2269
    :cond_106
    if-nez v6, :cond_10c

    .line 2271
    invoke-virtual {v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    goto :goto_113

    .line 2274
    :cond_10c
    shl-int v3, v7, v5

    sub-int/2addr v3, v7

    xor-int/2addr v3, v6

    invoke-virtual {v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2277
    .end local v6    # "isCdmaCard":I
    .end local v8    # "isHasCard":I
    :goto_113
    goto :goto_13f

    :cond_114
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v6

    if-eqz v6, :cond_13c

    .line 2281
    sget-object v6, Landroid/telephony/TelephonyManager$MultiSimVariants;->DSDS:Landroid/telephony/TelephonyManager$MultiSimVariants;

    if-ne v4, v6, :cond_125

    .line 2283
    shl-int v3, v7, v5

    sub-int/2addr v3, v7

    invoke-virtual {v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    goto :goto_13f

    .line 2284
    :cond_125
    sget-object v6, Landroid/telephony/TelephonyManager$MultiSimVariants;->TSTS:Landroid/telephony/TelephonyManager$MultiSimVariants;

    if-ne v4, v6, :cond_13f

    .line 2287
    const-string v6, "ro.vendor.mtk_external_sim_only_slots"

    invoke-static {v6, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2289
    .local v3, "vsimOnly":I
    if-eqz v3, :cond_135

    .line 2290
    invoke-virtual {v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    goto :goto_13b

    .line 2292
    :cond_135
    shl-int v6, v7, v5

    sub-int/2addr v6, v7

    invoke-virtual {v2, v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2294
    .end local v3    # "vsimOnly":I
    :goto_13b
    goto :goto_13f

    .line 2298
    :cond_13c
    invoke-virtual {v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2303
    :cond_13f
    :goto_13f
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    invoke-virtual {v3, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;->writeEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    .line 2304
    return-void
.end method

.method private blacklist handleServiceStateRequest(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V
    .registers 11
    .param p1, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 2307
    const/4 v0, 0x0

    .line 2308
    .local v0, "result":I
    const/4 v1, -0x1

    .line 2309
    .local v1, "voiceRejectCause":I
    const/4 v2, -0x1

    .line 2311
    .local v2, "dataRejectCause":I
    new-instance v3, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 2312
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v4

    .line 2314
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getSlotBitMask()I

    move-result v5

    const/16 v6, 0x3ef

    invoke-direct {v3, v4, v6, v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 2315
    .local v3, "response":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v4

    .line 2316
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v5

    .line 2315
    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubId(I)I

    move-result v4

    .line 2318
    .local v4, "subId":I
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/telephony/TelephonyManager;->getServiceStateForSubscriber(I)Landroid/telephony/ServiceState;

    move-result-object v5

    .line 2320
    .local v5, "ss":Landroid/telephony/ServiceState;
    if-eqz v5, :cond_64

    .line 2321
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleServiceStateRequest subId: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", ss = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 2322
    invoke-virtual {v5}, Landroid/telephony/ServiceState;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2321
    const-string v7, "ExternalSimMgr"

    invoke-static {v7, v6}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2323
    const/4 v6, 0x1

    invoke-virtual {v5, v6, v6}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v7

    .line 2326
    .local v7, "csInfo":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v7, :cond_59

    .line 2327
    invoke-virtual {v7}, Landroid/telephony/NetworkRegistrationInfo;->getRejectCause()I

    move-result v1

    .line 2329
    :cond_59
    const/4 v8, 0x2

    invoke-virtual {v5, v8, v6}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v6

    .line 2332
    .local v6, "psInfo":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v6, :cond_64

    .line 2333
    invoke-virtual {v6}, Landroid/telephony/NetworkRegistrationInfo;->getRejectCause()I

    move-result v2

    .line 2338
    .end local v6    # "psInfo":Landroid/telephony/NetworkRegistrationInfo;
    .end local v7    # "csInfo":Landroid/telephony/NetworkRegistrationInfo;
    :cond_64
    invoke-virtual {v3, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2340
    invoke-virtual {v3, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2342
    invoke-virtual {v3, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 2344
    iget-object v6, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    invoke-virtual {v6, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;->writeEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    .line 2345
    return-void
.end method

.method private blacklist isCapabilitySwitchDisabled()Z
    .registers 4

    .line 1721
    const-string v0, "ro.vendor.mtk_disable_cap_switch"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_b

    .line 1722
    return v2

    .line 1724
    :cond_b
    return v1
.end method

.method private blacklist isPlatformReady(I)Z
    .registers 5
    .param p1, "category"    # I

    .line 1670
    const/4 v0, 0x1

    .line 1672
    .local v0, "isReady":Z
    packed-switch p1, :pswitch_data_38

    .line 1685
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isPlatformReady invalid category: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ExternalSimMgr"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_36

    .line 1680
    :pswitch_1d
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 1681
    .local v1, "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->isAllRadioAvailable()Z

    move-result v0

    .line 1682
    goto :goto_36

    .line 1675
    .end local v1    # "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    :pswitch_28
    invoke-static {}, Lcom/android/internal/telephony/ProxyController;->getInstance()Lcom/android/internal/telephony/ProxyController;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/MtkProxyController;

    .line 1676
    .local v1, "ctrl":Lcom/mediatek/internal/telephony/MtkProxyController;
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkProxyController;->isCapabilitySwitching()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    move v0, v2

    .line 1677
    nop

    .line 1688
    .end local v1    # "ctrl":Lcom/mediatek/internal/telephony/MtkProxyController;
    :goto_36
    return v0

    nop

    :pswitch_data_38
    .packed-switch 0x2
        :pswitch_28
        :pswitch_1d
    .end packed-switch
.end method

.method private blacklist retryIfCapabilitySwitching(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I
    .registers 3
    .param p1, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1770
    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->retryIfPlatformNotReady(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;I)I

    move-result v0

    return v0
.end method

.method private blacklist retryIfPlatformNotReady(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;I)I
    .registers 9
    .param p1, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    .param p2, "category"    # I

    .line 1692
    const/4 v0, 0x0

    .line 1694
    .local v0, "result":I
    invoke-direct {p0, p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->isPlatformReady(I)Z

    move-result v1

    .line 1696
    .local v1, "isReady":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "retryIfPlatformNotReady category= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", isReady= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ExternalSimMgr"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1698
    if-nez v1, :cond_41

    .line 1699
    const/4 v2, 0x0

    .line 1702
    .local v2, "timeOut":I
    :cond_2a
    const-wide/16 v4, 0x7d0

    :try_start_2c
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2f
    .catch Ljava/lang/InterruptedException; {:try_start_2c .. :try_end_2f} :catch_32

    .line 1703
    add-int/lit16 v2, v2, 0x7d0

    .line 1706
    goto :goto_36

    .line 1704
    :catch_32
    move-exception v4

    .line 1705
    .local v4, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 1707
    .end local v4    # "e":Ljava/lang/InterruptedException;
    :goto_36
    invoke-direct {p0, p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->isPlatformReady(I)Z

    move-result v1

    .line 1708
    if-nez v1, :cond_41

    const v4, 0x9c40

    if-lt v2, v4, :cond_2a

    .line 1711
    .end local v2    # "timeOut":I
    :cond_41
    if-nez v1, :cond_49

    .line 1712
    const/4 v0, -0x2

    .line 1713
    const-string v2, "retryIfPlatformNotReady return not ready"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1716
    :cond_49
    return v0
.end method

.method private blacklist retryIfRadioUnavailable(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I
    .registers 3
    .param p1, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1766
    const/4 v0, 0x3

    invoke-direct {p0, p1, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->retryIfPlatformNotReady(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;I)I

    move-result v0

    return v0
.end method

.method private blacklist sendActiveAkaSimEvent(IZ)V
    .registers 15
    .param p1, "slotId"    # I
    .param p2, "turnOn"    # Z

    .line 1569
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendActiveAkaSimEvent["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ExternalSimMgr"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1572
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getVsimSlotId(I)I

    move-result v0

    .line 1573
    .local v0, "rsimSlot":I
    const/4 v1, 0x1

    if-ltz v0, :cond_37

    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    aget-boolean v2, v2, v0

    if-ne v2, v1, :cond_37

    .line 1574
    if-nez p2, :cond_37

    .line 1575
    const/16 v2, 0xca

    invoke-direct {p0, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendRsimAuthProgressEvent(I)V

    .line 1580
    :cond_37
    new-instance v2, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    const/4 v3, 0x0

    shl-int v4, v1, p1

    const/4 v5, 0x3

    invoke-direct {v2, v3, v5, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 1584
    .local v2, "akaEvent":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    const/4 v3, 0x0

    .line 1587
    .local v3, "eventId":I
    if-eqz p2, :cond_50

    .line 1588
    invoke-virtual {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v4

    invoke-static {v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$sfputsPreferedAkaSlot(I)V

    .line 1589
    const/4 v3, 0x6

    .line 1590
    const/4 v4, 0x6

    invoke-virtual {v2, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    goto :goto_5b

    .line 1592
    :cond_50
    const/4 v4, -0x1

    invoke-static {v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$sfputsPreferedAkaSlot(I)V

    .line 1593
    const/16 v3, 0xcb

    .line 1594
    const/16 v4, 0xcb

    invoke-virtual {v2, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 1597
    :goto_5b
    invoke-virtual {v2, v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 1600
    invoke-virtual {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v7

    invoke-static {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v8

    const/4 v10, 0x3

    const/4 v11, 0x0

    move-object v6, p0

    move v9, v3

    invoke-direct/range {v6 .. v11}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 1605
    if-ltz v0, :cond_7c

    iget-object v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    aget-boolean v4, v4, v0

    if-ne v4, v1, :cond_7c

    .line 1606
    if-ne p2, v1, :cond_7c

    .line 1607
    const/16 v1, 0xc9

    invoke-direct {p0, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendRsimAuthProgressEvent(I)V

    .line 1612
    :cond_7c
    return-void
.end method

.method private blacklist sendHotPlugEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;Z)V
    .registers 10
    .param p1, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    .param p2, "plugIn"    # Z

    .line 1458
    const/4 v0, 0x4

    .line 1459
    .local v0, "eventId":I
    if-nez p2, :cond_4

    .line 1460
    const/4 v0, 0x3

    .line 1464
    :cond_4
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    .line 1465
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v3

    .line 1464
    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, p0

    move v4, v0

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 1469
    return-void
.end method

.method private blacklist sendNoResponseError(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V
    .registers 11
    .param p1, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1337
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v1

    aget-boolean v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_19

    .line 1338
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v3

    aput-boolean v1, v0, v3

    .line 1339
    const/16 v0, 0xca

    invoke-direct {p0, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendRsimAuthProgressEvent(I)V

    .line 1344
    :cond_19
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getMdWaitingFlag(I)Z

    move-result v0

    if-ne v0, v2, :cond_74

    .line 1345
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v0

    invoke-direct {p0, v1, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->setMdWaitingFlag(ZI)V

    .line 1347
    new-instance v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1348
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v2

    .line 1349
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getMessageId()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getRspMessageId(I)I

    move-result v3

    .line 1350
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getSlotBitMask()I

    move-result v4

    invoke-direct {v0, v2, v3, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 1353
    .local v0, "response":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 1356
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 1357
    invoke-virtual {v0, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putByte(I)I

    .line 1358
    invoke-virtual {v0, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putByte(I)I

    .line 1360
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmCi(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v2

    aget-object v1, v1, v2

    move-object v2, v1

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1361
    invoke-virtual {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v3

    .line 1362
    invoke-virtual {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getMessageId()I

    move-result v4

    .line 1363
    invoke-virtual {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v5

    .line 1364
    invoke-virtual {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getInt()I

    move-result v6

    .line 1365
    invoke-virtual {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getDataByReadOffest()[B

    move-result-object v7

    .line 1360
    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/mediatek/internal/telephony/MtkRIL;->sendVsimOperation(IIII[BLandroid/os/Message;)Z

    .line 1367
    .end local v0    # "response":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    :cond_74
    return-void
.end method

.method private blacklist sendPlugOutEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V
    .registers 12
    .param p1, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1425
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    .line 1426
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v0

    .line 1425
    const-string v1, "vendor.gsm.external.sim.inserted"

    const-string v2, "0"

    invoke-static {v0, v1, v2}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1429
    .local v0, "isInserted":Ljava/lang/String;
    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 1430
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendPlugOutEvent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ExternalSimMgr"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5a

    .line 1432
    :cond_2e
    new-instance v1, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1433
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getTransactionId()I

    move-result v2

    .line 1435
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getSlotBitMask()I

    move-result v3

    const/4 v4, 0x3

    invoke-direct {v1, v2, v4, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 1438
    .local v1, "plugOutEvent":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    invoke-virtual {v1, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 1440
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 1442
    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->setMdWaitingFlag(ZI)V

    .line 1449
    invoke-virtual {p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v5

    invoke-static {v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v6

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v7, 0x3

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 1455
    .end local v1    # "plugOutEvent":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    :goto_5a
    return-void
.end method

.method private blacklist sendRsimAuthProgressEvent(I)V
    .registers 13
    .param p1, "eventId"    # I

    .line 1504
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsSwitchRfSuccessful:Z

    .line 1506
    const/4 v1, 0x3

    invoke-direct {p0, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getVsimSlotId(I)I

    move-result v1

    .line 1507
    .local v1, "akaSim":I
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->getVsimSlotId(I)I

    move-result v2

    .line 1509
    .local v2, "rSim":I
    const/4 v3, 0x1

    const-string v4, "ExternalSimMgr"

    if-ltz v1, :cond_f0

    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v5

    if-gt v1, v5, :cond_f0

    if-ltz v2, :cond_f0

    .line 1510
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v5

    if-le v2, v5, :cond_2a

    goto/16 :goto_f0

    .line 1517
    :cond_2a
    const/16 v5, 0xc9

    if-ne p1, v5, :cond_64

    .line 1518
    iput-boolean v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsAkaOccupyRf:Z

    .line 1519
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v5

    .line 1520
    .local v5, "ctrl":Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    invoke-virtual {v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSlotIndex(I)I

    move-result v6

    .line 1521
    .local v6, "defaultDataSlot":I
    if-ne v6, v1, :cond_75

    .line 1522
    invoke-virtual {v5, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubId(I)I

    move-result v7

    .line 1523
    .local v7, "subId":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "sendRsimAuthProgressEvent aka sim is default data, set to "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1525
    invoke-virtual {v5, v7}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    .line 1526
    invoke-static {}, Lcom/android/internal/telephony/RadioConfig;->getInstance()Lcom/android/internal/telephony/RadioConfig;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v8, v2, v9}, Lcom/android/internal/telephony/RadioConfig;->setPreferredDataModem(ILandroid/os/Message;)V

    goto :goto_75

    .line 1528
    .end local v5    # "ctrl":Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .end local v6    # "defaultDataSlot":I
    .end local v7    # "subId":I
    :cond_64
    const/16 v5, 0xca

    if-ne p1, v5, :cond_75

    .line 1529
    iget-boolean v5, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsAkaOccupyRf:Z

    if-nez v5, :cond_72

    .line 1530
    const-string v0, "sendRsimAuthProgressEvent, aka didn\'t occupy rf"

    invoke-static {v4, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1531
    return-void

    .line 1533
    :cond_72
    iput-boolean v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsAkaOccupyRf:Z

    goto :goto_76

    .line 1528
    :cond_75
    :goto_75
    nop

    .line 1535
    :goto_76
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "sendRsimAuthProgressEvent mIsWaitingAuthRsp["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "]: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsWaitingAuthRsp:[Z

    aget-boolean v6, v6, v2

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1538
    new-instance v5, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    const/16 v6, 0x3eb

    shl-int v7, v3, v1

    invoke-direct {v5, v0, v6, v7}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    move-object v0, v5

    .line 1544
    .local v0, "event":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    invoke-virtual {v0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 1546
    invoke-virtual {v0, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 1548
    new-instance v3, Landroid/os/Message;

    invoke-direct {v3}, Landroid/os/Message;-><init>()V

    .line 1549
    .local v3, "msg":Landroid/os/Message;
    iput-object v0, v3, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1550
    iget-object v5, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmEventHandler(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/os/Message;->setTarget(Landroid/os/Handler;)V

    .line 1553
    invoke-virtual {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v6

    invoke-static {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->-$$Nest$fgetmTransactionId(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    move-result v7

    const/4 v9, 0x1

    move-object v5, p0

    move v8, p1

    move-object v10, v3

    invoke-direct/range {v5 .. v10}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendVsimNotification(IIIILandroid/os/Message;)V

    .line 1558
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "sendRsimAuthProgressEvent eventId: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1562
    :try_start_df
    iget-object v5, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v5}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmLock(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->wait()V
    :try_end_e8
    .catch Ljava/lang/InterruptedException; {:try_start_df .. :try_end_e8} :catch_e9

    .line 1565
    goto :goto_ef

    .line 1563
    :catch_e9
    move-exception v5

    .line 1564
    .local v5, "e":Ljava/lang/InterruptedException;
    const-string v6, "sendRsimAuthProgressEvent InterruptedException."

    invoke-static {v4, v6}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1566
    .end local v5    # "e":Ljava/lang/InterruptedException;
    :goto_ef
    return-void

    .line 1511
    .end local v0    # "event":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    .end local v3    # "msg":Landroid/os/Message;
    :cond_f0
    :goto_f0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "sendRsimAuthProgressEvent aka sim: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", rsim: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1512
    iput-boolean v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsSwitchRfSuccessful:Z

    .line 1513
    return-void
.end method

.method private blacklist sendSetRsimMappingInfoSync(II)I
    .registers 10
    .param p1, "slotId"    # I
    .param p2, "transactionId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1399
    new-instance v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    const/4 v1, 0x1

    shl-int v2, v1, p1

    const/4 v3, 0x0

    const/16 v4, 0x3eb

    invoke-direct {v0, v3, v4, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 1404
    .local v0, "event":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 1406
    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 1408
    new-instance v5, Landroid/os/Message;

    invoke-direct {v5}, Landroid/os/Message;-><init>()V

    .line 1409
    .local v5, "msg":Landroid/os/Message;
    iput-object v0, v5, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1410
    iget-object v6, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmEventHandler(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/os/Message;->setTarget(Landroid/os/Handler;)V

    .line 1411
    iget-object v6, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v6}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmCi(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v6

    aget-object v6, v6, p1

    check-cast v6, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v6, p2, v2, v4, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->sendVsimNotification(IIILandroid/os/Message;)Z

    move-result v2

    .line 1414
    .local v2, "result":Z
    const-string v4, "ExternalSimMgr"

    if-ne v2, v1, :cond_44

    .line 1415
    const-string v1, "sendSetRsimMappingInfoSync before mLock.wait"

    invoke-static {v4, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1416
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmLock(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 1417
    return v3

    .line 1419
    :cond_44
    const-string v1, "sendSetRsimMappingInfoSync fail."

    invoke-static {v4, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1420
    const/4 v1, -0x2

    return v1
.end method

.method private blacklist sendVsimNotification(IIIILandroid/os/Message;)V
    .registers 11
    .param p1, "slotId"    # I
    .param p2, "transactionId"    # I
    .param p3, "eventId"    # I
    .param p4, "simType"    # I
    .param p5, "message"    # Landroid/os/Message;

    .line 1372
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmCi(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v0

    aget-object v0, v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p2, p3, p4, p5}, Lcom/mediatek/internal/telephony/MtkRIL;->sendVsimNotification(IIILandroid/os/Message;)Z

    move-result v0

    .line 1375
    .local v0, "result":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendVsimNotification result = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ExternalSimMgr"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1377
    if-nez p5, :cond_4b

    .line 1378
    const/4 v1, 0x0

    .line 1379
    .local v1, "timeOut":I
    :goto_29
    if-nez v0, :cond_4b

    const v3, 0x9c40

    if-ge v1, v3, :cond_4b

    .line 1381
    const-wide/16 v3, 0x7d0

    :try_start_32
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_35
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_35} :catch_38

    .line 1382
    add-int/lit16 v1, v1, 0x7d0

    .line 1385
    goto :goto_3c

    .line 1383
    :catch_38
    move-exception v3

    .line 1384
    .local v3, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 1387
    .end local v3    # "e":Ljava/lang/InterruptedException;
    :goto_3c
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-static {v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fgetmCi(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v3

    aget-object v3, v3, p1

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v3, p2, p3, p4, p5}, Lcom/mediatek/internal/telephony/MtkRIL;->sendVsimNotification(IIILandroid/os/Message;)Z

    move-result v0

    goto :goto_29

    .line 1392
    .end local v1    # "timeOut":I
    :cond_4b
    if-nez v0, :cond_52

    .line 1393
    const-string v1, "sendVsimNotification fail until 40000"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1395
    :cond_52
    return-void
.end method

.method private blacklist setDataStream(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;)V
    .registers 5
    .param p1, "vsimAdpatorIo"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;
    .param p2, "vsimRilIo"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    .line 1248
    iput-object p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimAdaptorIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    .line 1249
    iput-object p2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mVsimRilIo:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;

    .line 1250
    const-string v0, "ExternalSimMgr"

    const-string v1, "VsimEvenHandler setDataStream done."

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1251
    return-void
.end method

.method private blacklist setMdWaitingFlag(ZI)V
    .registers 4
    .param p1, "isWaiting"    # Z
    .param p2, "slotId"    # I

    .line 1615
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->setMdWaitingFlag(ZLcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;I)V

    .line 1616
    return-void
.end method

.method private blacklist setMdWaitingFlag(ZLcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;I)V
    .registers 12
    .param p1, "isWaiting"    # Z
    .param p2, "event"    # Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    .param p3, "slotId"    # I

    .line 1619
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setMdWaitingFlag["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ExternalSimMgr"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1620
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mIsMdWaitingResponse:[Z

    aput-boolean p1, v0, p3

    .line 1622
    const/4 v0, 0x1

    if-ne p1, v0, :cond_ab

    .line 1623
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    aput-object p2, v2, p3

    .line 1625
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    aget-object v2, v2, p3

    if-nez v2, :cond_3c

    .line 1626
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    new-instance v3, Ljava/util/Timer;

    invoke-direct {v3, v0}, Ljava/util/Timer;-><init>(Z)V

    aput-object v3, v2, p3

    .line 1630
    :cond_3c
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    .line 1631
    if-eqz p2, :cond_46

    invoke-virtual {p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v0

    goto :goto_47

    :cond_46
    const/4 v0, -0x1

    .line 1630
    :goto_47
    const-string v2, "vendor.gsm.external.sim.enabled"

    const-string v3, "0"

    invoke-static {v0, v2, v3}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1636
    .local v0, "isVsimEnabled":Ljava/lang/String;
    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_70

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5e

    goto :goto_70

    .line 1650
    :cond_5e
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    aget-object v1, v1, p3

    new-instance v2, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$TimeOutTimerTask;

    invoke-direct {v2, p0, p3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$TimeOutTimerTask;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;I)V

    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimeOut:[I

    aget v3, v3, p3

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto :goto_aa

    .line 1637
    :cond_70
    :goto_70
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    aget-object v2, v2, p3

    new-instance v3, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$TimeOutTimerTask;

    invoke-direct {v3, p0, p3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$TimeOutTimerTask;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;I)V

    const-wide/16 v4, 0x1f4

    invoke-virtual {v2, v3, v4, v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 1643
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mLastDisableEventTime:J

    const-wide/16 v6, 0x1388

    add-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-lez v2, :cond_92

    .line 1644
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mTryResetModemRunnable:Ljava/lang/Runnable;

    const-wide/16 v3, 0x7d0

    invoke-virtual {p0, v2, v3, v4}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1647
    :cond_92
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "recevice modem event under vsim disabled state. lastDisableTime:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mLastDisableEventTime:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1654
    .end local v0    # "isVsimEnabled":Ljava/lang/String;
    :goto_aa
    goto :goto_c8

    .line 1655
    :cond_ab
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    aget-object v0, v0, p3

    const/4 v1, 0x0

    if-eqz v0, :cond_c4

    .line 1656
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    aget-object v0, v0, p3

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 1657
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    aget-object v0, v0, p3

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    .line 1658
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mNoResponseTimer:[Ljava/util/Timer;

    aput-object v1, v0, p3

    .line 1660
    :cond_c4
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mWaitingEvent:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    aput-object v1, v0, p3

    .line 1662
    :goto_c8
    return-void
.end method

.method private blacklist switchModemCapability(I)Z
    .registers 12
    .param p1, "rsimSlot"    # I

    .line 1727
    invoke-static {}, Lcom/android/internal/telephony/ProxyController;->getInstance()Lcom/android/internal/telephony/ProxyController;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkProxyController;

    .line 1728
    .local v0, "ctrl":Lcom/mediatek/internal/telephony/MtkProxyController;
    invoke-direct {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->isCapabilitySwitchDisabled()Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "ExternalSimMgr"

    if-nez v1, :cond_8c

    if-eqz v0, :cond_1c

    .line 1729
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->getMaxRafSupported()I

    move-result v1

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->getMinRafSupported()I

    move-result v4

    if-ne v1, v4, :cond_1c

    goto :goto_8c

    .line 1736
    :cond_1c
    if-eqz v0, :cond_89

    .line 1737
    :try_start_1e
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    .line 1738
    .local v1, "len":I
    new-array v4, v1, [Landroid/telephony/RadioAccessFamily;

    .line 1739
    .local v4, "rafs":[Landroid/telephony/RadioAccessFamily;
    const/4 v5, 0x0

    .line 1740
    .local v5, "atLeastOneMatch":Z
    const/4 v6, 0x0

    .local v6, "phoneId":I
    :goto_2a
    if-ge v6, v1, :cond_62

    .line 1742
    if-ne v6, p1, :cond_34

    .line 1743
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->getMaxRafSupported()I

    move-result v7

    .line 1744
    .local v7, "raf":I
    const/4 v5, 0x1

    goto :goto_38

    .line 1746
    .end local v7    # "raf":I
    :cond_34
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->getMinRafSupported()I

    move-result v7

    .line 1748
    .restart local v7    # "raf":I
    :goto_38
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[switchModemCapability] raf["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "]="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1749
    new-instance v8, Landroid/telephony/RadioAccessFamily;

    invoke-direct {v8, v6, v7}, Landroid/telephony/RadioAccessFamily;-><init>(II)V

    aput-object v8, v4, v6

    .line 1740
    .end local v7    # "raf":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_2a

    .line 1751
    .end local v6    # "phoneId":I
    :cond_62
    if-eqz v5, :cond_68

    .line 1752
    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/MtkProxyController;->setRadioCapability([Landroid/telephony/RadioAccessFamily;)Z

    .line 1753
    return v2

    .line 1755
    :cond_68
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[switchModemCapability] rsim error:"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7e
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_7e} :catch_7f

    goto :goto_89

    .line 1758
    .end local v1    # "len":I
    .end local v4    # "rafs":[Landroid/telephony/RadioAccessFamily;
    .end local v5    # "atLeastOneMatch":Z
    :catch_7f
    move-exception v1

    .line 1759
    .local v1, "e":Ljava/lang/RuntimeException;
    const-string v2, "[switchModemCapability] setRadioCapability: Runtime Exception"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1760
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    goto :goto_8a

    .line 1761
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :cond_89
    :goto_89
    nop

    .line 1762
    :goto_8a
    const/4 v1, 0x0

    return v1

    .line 1730
    :cond_8c
    :goto_8c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[switchModemCapability] no need switch for disabled or same raf:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1731
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->getMinRafSupported()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1730
    invoke-static {v3, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1732
    iget-object v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->this$0:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    const/4 v3, 0x2

    invoke-static {v1, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->-$$Nest$fputmSetCapabilityDone(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;I)V

    .line 1733
    return v2
.end method

.method private blacklist waitSimPlugOut(II)V
    .registers 9
    .param p1, "slotId"    # I
    .param p2, "duration"    # I

    .line 2155
    invoke-static {}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getInstance()Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    move-result-object v0

    .line 2156
    .local v0, "ctrl":Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;
    const/4 v1, 0x6

    .line 2157
    .local v1, "state":I
    const/4 v2, 0x0

    .line 2158
    .local v2, "subInfos":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    const/4 v3, 0x0

    .line 2161
    .local v3, "timeOut":I
    :cond_7
    const-wide/16 v4, 0xc8

    :try_start_9
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_c
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_c} :catch_f

    .line 2162
    add-int/lit16 v3, v3, 0xc8

    .line 2165
    goto :goto_13

    .line 2163
    :catch_f
    move-exception v4

    .line 2164
    .local v4, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 2166
    .end local v4    # "e":Ljava/lang/InterruptedException;
    :goto_13
    invoke-static {p1}, Landroid/telephony/TelephonyManager;->getSimStateForSlotIndex(I)I

    move-result v1

    .line 2170
    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubInfoUsingSlotIndexPrivileged(I)Ljava/util/List;

    move-result-object v2

    .line 2171
    const/4 v4, 0x1

    if-eq v1, v4, :cond_23

    const/4 v4, 0x6

    if-eq v1, v4, :cond_23

    if-nez v1, :cond_2b

    :cond_23
    if-eqz v2, :cond_2d

    .line 2174
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2d

    :cond_2b
    if-lt v3, p2, :cond_7

    .line 2176
    :cond_2d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "waitSimPlugOut, state="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", timeOut="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ExternalSimMgr"

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2177
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 1216
    const/4 v0, 0x0

    .line 1217
    .local v0, "event":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v1, v1, Landroid/os/AsyncResult;

    if-eqz v1, :cond_11

    .line 1218
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1219
    .local v1, "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1220
    .end local v1    # "ar":Landroid/os/AsyncResult;
    goto :goto_16

    .line 1221
    :cond_11
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v0, v1

    check-cast v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    .line 1224
    :goto_16
    invoke-virtual {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->getFirstSlotId()I

    move-result v1

    .line 1226
    .local v1, "slotId":I
    if-ltz v1, :cond_70

    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v2

    if-ge v1, v2, :cond_70

    .line 1227
    :goto_26
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mEventHandlingThread:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    aget-object v2, v2, v1

    if-eqz v2, :cond_5f

    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mEventHandlingThread:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    aget-object v2, v2, v1

    .line 1228
    invoke-virtual {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;->isWaiting()Z

    move-result v2

    if-eqz v2, :cond_5f

    .line 1230
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleMessage["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] thread running, delay 100 ms..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ExternalSimMgr"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1233
    const-wide/16 v2, 0x64

    :try_start_56
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_59
    .catch Ljava/lang/InterruptedException; {:try_start_56 .. :try_end_59} :catch_5a

    .line 1236
    :goto_59
    goto :goto_26

    .line 1234
    :catch_5a
    move-exception v2

    .line 1235
    .local v2, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/InterruptedException;
    goto :goto_59

    .line 1239
    :cond_5f
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mEventHandlingThread:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    new-instance v3, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    invoke-direct {v3, p0, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    aput-object v3, v2, v1

    .line 1240
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->mEventHandlingThread:[Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;->start()V

    goto :goto_7c

    .line 1243
    :cond_70
    new-instance v2, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    invoke-direct {v2, p0, v3}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)V

    invoke-virtual {v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler$eventHandlerTread;->start()V

    .line 1245
    :goto_7c
    return-void
.end method
