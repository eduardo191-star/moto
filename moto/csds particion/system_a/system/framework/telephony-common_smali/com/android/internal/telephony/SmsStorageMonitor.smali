.class public Lcom/android/internal/telephony/SmsStorageMonitor;
.super Landroid/os/Handler;
.source "SmsStorageMonitor.java"


# static fields
.field protected static final blacklist WAKE_LOCK_TIMEOUT:I = 0x1388


# instance fields
.field protected final greylist-max-r mCi:Lcom/android/internal/telephony/CommandsInterface;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation
.end field

.field protected final blacklist mContext:Landroid/content/Context;

.field blacklist mInitialStorageAvailableStatus:Z

.field private blacklist mIsMemoryStatusReportingFailed:Z

.field private blacklist mIsWaitingResponse:Z

.field private blacklist mMaxRetryCount:I

.field private blacklist mMemoryStatusOverrideFlag:Z

.field private blacklist mNeedNewReporting:Z

.field private blacklist mPendingIccFullNotify:Z

.field protected blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private final blacklist mResultReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mRetryCount:I

.field private blacklist mRetryDelay:I

.field blacklist mStorageAvailable:Z

.field protected blacklist mWakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmPendingIccFullNotify(Lcom/android/internal/telephony/SmsStorageMonitor;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mPendingIccFullNotify:Z

    return p0
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;)V
    .registers 6

    .line 126
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    const/4 v0, 0x1

    .line 88
    iput v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mMaxRetryCount:I

    const/16 v1, 0x1388

    .line 89
    iput v1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryDelay:I

    const/4 v1, 0x0

    .line 90
    iput v1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryCount:I

    .line 91
    iput-boolean v1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mIsWaitingResponse:Z

    .line 92
    iput-boolean v1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mNeedNewReporting:Z

    .line 93
    iput-boolean v1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mIsMemoryStatusReportingFailed:Z

    .line 96
    iput-boolean v1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mPendingIccFullNotify:Z

    .line 107
    iput-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mStorageAvailable:Z

    .line 109
    iput-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mInitialStorageAvailableStatus:Z

    .line 111
    iput-boolean v1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mMemoryStatusOverrideFlag:Z

    .line 338
    new-instance v1, Lcom/android/internal/telephony/SmsStorageMonitor$1;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/SmsStorageMonitor$1;-><init>(Lcom/android/internal/telephony/SmsStorageMonitor;)V

    iput-object v1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mResultReceiver:Landroid/content/BroadcastReceiver;

    .line 127
    iput-object p1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 128
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mContext:Landroid/content/Context;

    .line 129
    iget-object p1, p1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iput-object p1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 131
    invoke-direct {p0}, Lcom/android/internal/telephony/SmsStorageMonitor;->createWakelock()V

    const/4 v3, 0x0

    .line 133
    invoke-interface {p1, p0, v0, v3}, Lcom/android/internal/telephony/CommandsInterface;->setOnIccSmsFull(Landroid/os/Handler;ILjava/lang/Object;)V

    const/4 v0, 0x5

    .line 134
    invoke-interface {p1, p0, v0, v3}, Lcom/android/internal/telephony/CommandsInterface;->registerForOn(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 138
    new-instance p0, Landroid/content/IntentFilter;

    invoke-direct {p0}, Landroid/content/IntentFilter;-><init>()V

    .line 139
    const-string p1, "android.intent.action.DEVICE_STORAGE_FULL"

    invoke-virtual {p0, p1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 140
    const-string p1, "android.intent.action.DEVICE_STORAGE_NOT_FULL"

    invoke-virtual {p0, p1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 142
    const-string p1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {p0, p1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 144
    invoke-virtual {v2, v1, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private blacklist createWakelock()V
    .registers 4

    .line 291
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mContext:Landroid/content/Context;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 292
    const-string v1, "SmsStorageMonitor"

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 293
    invoke-virtual {v0, v2}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    return-void
.end method

.method private blacklist sendMemoryStatusReport(Z)V
    .registers 6

    const/4 v0, 0x1

    .line 274
    iput-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mIsWaitingResponse:Z

    .line 275
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x111022f

    .line 276
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_36

    .line 277
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccSmsInterfaceManager()Lcom/android/internal/telephony/IccSmsInterfaceManager;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 279
    const-string v2, "SmsStorageMonitor1"

    const-string v3, "sendMemoryStatusReport: smsIfcMngr is available"

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    iget-object v2, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager;->mDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    invoke-virtual {v2}, Lcom/android/internal/telephony/SmsDispatchersController;->isIms()Z

    move-result v2

    if-eqz v2, :cond_36

    if-eqz p1, :cond_36

    .line 281
    iget-object p1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager;->mDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    .line 282
    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    .line 281
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/SmsDispatchersController;->reportSmsMemoryStatus(Landroid/os/Message;)V

    return-void

    .line 287
    :cond_36
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Lcom/android/internal/telephony/CommandsInterface;->reportSmsMemoryStatus(ZLandroid/os/Message;)V

    return-void
.end method


# virtual methods
.method public blacklist clearMemoryStatusOverride()V
    .registers 2

    .line 168
    iget-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mInitialStorageAvailableStatus:Z

    iput-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mStorageAvailable:Z

    const/4 v0, 0x0

    .line 169
    iput-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mMemoryStatusOverrideFlag:Z

    return-void
.end method

.method public blacklist dispose()V
    .registers 2

    .line 183
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0, p0}, Lcom/android/internal/telephony/CommandsInterface;->unSetOnIccSmsFull(Landroid/os/Handler;)V

    .line 184
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0, p0}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForOn(Landroid/os/Handler;)V

    .line 185
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mResultReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public blacklist handleIccFull()V
    .registers 8

    .line 303
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mContext:Landroid/content/Context;

    const-string v1, "user"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 304
    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    const-string v1, "SmsStorageMonitor1"

    const/4 v2, 0x1

    if-nez v0, :cond_1b

    .line 305
    iput-boolean v2, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mPendingIccFullNotify:Z

    .line 306
    const-string p0, "too early, wait for boot complete to send broadcast"

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 310
    :cond_1b
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 311
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    .line 310
    invoke-static {v0, v3}, Lcom/android/internal/telephony/util/TelephonyUtils;->getSubscriptionUserHandle(Landroid/content/Context;I)Landroid/os/UserHandle;

    move-result-object v0

    .line 312
    iget-object v3, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    invoke-static {v3, v4, v0}, Lcom/android/internal/telephony/SmsApplication;->getDefaultSimFullApplicationAsUser(Landroid/content/Context;ZLandroid/os/UserHandle;)Landroid/content/ComponentName;

    move-result-object v0

    const-wide/16 v5, 0x1388

    if-nez v0, :cond_43

    .line 316
    iput-boolean v2, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mPendingIccFullNotify:Z

    .line 317
    const-string v0, "ComponentName is NULL"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x65

    .line 318
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0, v5, v6}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void

    .line 323
    :cond_43
    iput-boolean v4, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mPendingIccFullNotify:Z

    .line 326
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.provider.Telephony.SIM_FULL"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 327
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 328
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0, v5, v6}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 329
    iget-object v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-static {v1, v0}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 330
    iget-object p0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.RECEIVE_SMS"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 11

    .line 194
    iget-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mStorageAvailable:Z

    .line 196
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_11d

    const/4 v3, 0x2

    const/4 v4, 0x4

    const-string v5, "(full)"

    const-string v6, "(not full)"

    const/4 v7, 0x0

    const-string v8, "SmsStorageMonitor1"

    if-eq v1, v3, :cond_ef

    const/4 v3, 0x3

    if-eq v1, v3, :cond_65

    if-eq v1, v4, :cond_49

    const/4 p1, 0x5

    if-eq v1, p1, :cond_29

    const/16 p1, 0x65

    if-eq v1, p1, :cond_20

    goto/16 :goto_120

    .line 266
    :cond_20
    iget-boolean p1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mPendingIccFullNotify:Z

    if-eqz p1, :cond_120

    .line 267
    invoke-virtual {p0}, Lcom/android/internal/telephony/SmsStorageMonitor;->handleIccFull()V

    goto/16 :goto_120

    .line 259
    :cond_29
    iget-boolean p1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mIsMemoryStatusReportingFailed:Z

    if-eqz p1, :cond_120

    .line 260
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EVENT_RADIO_ON - report failed sms memory status"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_3a

    move-object v5, v6

    .line 261
    :cond_3a
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 260
    invoke-static {v8, p1}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SmsStorageMonitor;->sendMemoryStatusReport(Z)V

    goto/16 :goto_120

    .line 253
    :cond_49
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EVENT_RETRY_MEMORY_STATUS_REPORTING - retry"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_56

    move-object v5, v6

    .line 254
    :cond_56
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 253
    invoke-static {v8, p1}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SmsStorageMonitor;->sendMemoryStatusReport(Z)V

    goto/16 :goto_120

    .line 220
    :cond_65
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 221
    iput-boolean v7, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mIsWaitingResponse:Z

    .line 222
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_REPORT_MEMORY_STATUS_DONE - "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    iget-object v3, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_7c

    const-string v3, "succeeded"

    goto :goto_7e

    :cond_7c
    const-string v3, "failed"

    :goto_7e
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 222
    invoke-static {v8, v1}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    iget-boolean v1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mNeedNewReporting:Z

    if-eqz v1, :cond_ac

    .line 225
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EVENT_REPORT_MEMORY_STATUS_DONE - report again now"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_99

    move-object v5, v6

    .line 226
    :cond_99
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 225
    invoke-static {v8, p1}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    iput-boolean v7, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mNeedNewReporting:Z

    .line 229
    iput v7, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryCount:I

    .line 230
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SmsStorageMonitor;->sendMemoryStatusReport(Z)V

    goto/16 :goto_120

    .line 232
    :cond_ac
    iget-object p1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz p1, :cond_ea

    .line 233
    iget p1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryCount:I

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryCount:I

    iget v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mMaxRetryCount:I

    if-ge p1, v0, :cond_e0

    .line 234
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "EVENT_REPORT_MEMORY_STATUS_DONE - retry in "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryDelay:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "ms"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v8, p1}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    invoke-virtual {p0, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    iget v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryDelay:I

    int-to-long v0, v0

    .line 236
    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_120

    .line 240
    :cond_e0
    const-string p1, "EVENT_REPORT_MEMORY_STATUS_DONE - no retry anymore(pended)"

    invoke-static {v8, p1}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    iput v7, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryCount:I

    .line 243
    iput-boolean v2, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mIsMemoryStatusReportingFailed:Z

    goto :goto_120

    .line 246
    :cond_ea
    iput v7, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryCount:I

    .line 247
    iput-boolean v7, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mIsMemoryStatusReportingFailed:Z

    goto :goto_120

    .line 202
    :cond_ef
    iget-boolean p1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mIsWaitingResponse:Z

    if-eqz p1, :cond_fb

    .line 203
    const-string p1, "EVENT_REPORT_MEMORY_STATUS - deferred"

    invoke-static {v8, p1}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    iput-boolean v2, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mNeedNewReporting:Z

    goto :goto_120

    .line 208
    :cond_fb
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EVENT_REPORT_MEMORY_STATUS - report sms memory status"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_108

    move-object v5, v6

    .line 209
    :cond_108
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 208
    invoke-static {v8, p1}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    invoke-virtual {p0, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 213
    iput-boolean v7, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mIsMemoryStatusReportingFailed:Z

    .line 214
    iput v7, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryCount:I

    .line 215
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SmsStorageMonitor;->sendMemoryStatusReport(Z)V

    goto :goto_120

    .line 198
    :cond_11d
    invoke-virtual {p0}, Lcom/android/internal/telephony/SmsStorageMonitor;->handleIccFull()V

    :cond_120
    :goto_120
    return-void
.end method

.method public blacklist isStorageAvailable()Z
    .registers 1

    .line 335
    iget-boolean p0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mStorageAvailable:Z

    return p0
.end method

.method public blacklist sendMemoryStatusOverride(Z)V
    .registers 3

    .line 154
    iget-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mMemoryStatusOverrideFlag:Z

    if-nez v0, :cond_b

    .line 155
    iget-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mStorageAvailable:Z

    iput-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mInitialStorageAvailableStatus:Z

    const/4 v0, 0x1

    .line 156
    iput-boolean v0, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mMemoryStatusOverrideFlag:Z

    .line 158
    :cond_b
    iput-boolean p1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mStorageAvailable:Z

    if-eqz p1, :cond_17

    const/4 p1, 0x2

    .line 160
    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_17
    return-void
.end method

.method public blacklist setMaxRetries(I)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 174
    iput p1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mMaxRetryCount:I

    return-void
.end method

.method public blacklist setRetryDelayInMillis(I)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 179
    iput p1, p0, Lcom/android/internal/telephony/SmsStorageMonitor;->mRetryDelay:I

    return-void
.end method
