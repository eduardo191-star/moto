.class public Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;
.super Lcom/android/internal/telephony/MultiSimSettingController;
.source "MtkMultiSimSettingController.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkMultiSimSettingController"

.field private static final blacklist NO_SIM_STRING_LENGTH:I = 0x3


# instance fields
.field private blacklist mActiveModemCount:I

.field private blacklist mCarrierConfigsNotLoadedHappened:Z

.field private blacklist mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

.field private blacklist mSimCloseMode:I

.field private blacklist mSimMeLockSupport:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 125
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/MultiSimSettingController;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 118
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    .line 119
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimMeLockSupport:Z

    .line 120
    iput v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    .line 121
    iput v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mActiveModemCount:I

    .line 122
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mCarrierConfigsNotLoadedHappened:Z

    .line 126
    new-instance v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    .line 127
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->initSimMeLock(Landroid/content/Context;)V

    .line 128
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->initSimCloseMode(Landroid/content/Context;)V

    .line 129
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;)V
    .registers 1
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;

    .line 112
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->updateDefaults()V

    return-void
.end method

.method public static blacklist init(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/MultiSimSettingController;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 136
    const-class v0, Lcom/android/internal/telephony/MultiSimSettingController;

    monitor-enter v0

    .line 137
    :try_start_3
    sget-object v1, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->sInstance:Lcom/android/internal/telephony/MultiSimSettingController;

    if-nez v1, :cond_f

    .line 138
    new-instance v1, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;

    invoke-direct {v1, p0, p1}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    sput-object v1, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->sInstance:Lcom/android/internal/telephony/MultiSimSettingController;

    goto :goto_29

    .line 140
    :cond_f
    const-string v1, "MtkMultiSimSettingController"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "init() called multiple times!  sInstance = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->sInstance:Lcom/android/internal/telephony/MultiSimSettingController;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    :goto_29
    sget-object v1, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->sInstance:Lcom/android/internal/telephony/MultiSimSettingController;

    monitor-exit v0

    return-object v1

    .line 143
    :catchall_2d
    move-exception v1

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_2d

    throw v1
.end method

.method private blacklist initSimCloseMode(Landroid/content/Context;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;

    .line 308
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->simSwitchMode()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sim close mode is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 310
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3c

    .line 311
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 312
    const-string v1, "msim_mode_setting"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    new-instance v3, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController$2;

    invoke-direct {v3, p0, v2}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController$2;-><init>(Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;Landroid/os/Handler;)V

    .line 311
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    goto :goto_58

    .line 322
    :cond_3c
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_58

    .line 323
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getCommandsInterfaces()[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v0

    .line 324
    .local v0, "cis":[Lcom/android/internal/telephony/CommandsInterface;
    array-length v1, v0

    iput v1, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mActiveModemCount:I

    .line 325
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_49
    iget v3, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mActiveModemCount:I

    if-ge v1, v3, :cond_58

    .line 327
    aget-object v3, v0, v1

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v4, 0x4

    invoke-virtual {v3, p0, v4, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimPower(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 325
    add-int/lit8 v1, v1, 0x1

    goto :goto_49

    .line 330
    .end local v0    # "cis":[Lcom/android/internal/telephony/CommandsInterface;
    .end local v1    # "i":I
    :cond_58
    :goto_58
    return-void
.end method

.method private blacklist initSimMeLock(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 217
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getSimLockPolicy()I

    move-result v0

    if-eqz v0, :cond_25

    .line 219
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 220
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.mediatek.phone.ACTION_SIM_SLOT_LOCK_POLICY_INFORMATION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 221
    new-instance v1, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController$1;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController$1;-><init>(Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;)V

    const/4 v2, 0x4

    invoke-virtual {p1, v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 236
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimMeLockSupport:Z

    .line 237
    const-string v1, "initSimMeLock done."

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 239
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_25
    return-void
.end method

.method private blacklist isRadioOffBySimManagement(I)Z
    .registers 5
    .param p1, "subId"    # I

    .line 412
    const/4 v0, 0x0

    .line 414
    .local v0, "result":Z
    :try_start_1
    const-string v1, "phoneEx"

    .line 415
    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/IMtkTelephonyEx;

    move-result-object v1

    .line 416
    .local v1, "iTelEx":Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    if-nez v1, :cond_14

    .line 417
    const-string v2, "iTelEx is null!"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 418
    const/4 v2, 0x0

    return v2

    .line 420
    :cond_14
    invoke-interface {v1, p1}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx;->isRadioOffBySimManagement(I)Z

    move-result v2
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_18} :catch_1a

    move v0, v2

    .line 423
    .end local v1    # "iTelEx":Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    goto :goto_1e

    .line 421
    :catch_1a
    move-exception v1

    .line 422
    .local v1, "ex":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 424
    .end local v1    # "ex":Landroid/os/RemoteException;
    :goto_1e
    return v0
.end method

.method private blacklist isSimClosed(I)Z
    .registers 6
    .param p1, "subId"    # I

    .line 399
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    .line 400
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->isRadioOffBySimManagement(I)Z

    move-result v0

    return v0

    .line 401
    :cond_a
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_22

    .line 402
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result v0

    .line 403
    .local v0, "id":I
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v2

    .line 404
    invoke-virtual {v2, v0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getSimOnOffState(I)I

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_22

    .line 405
    return v1

    .line 408
    .end local v0    # "id":I
    :cond_22
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "msg"    # Ljava/lang/String;

    .line 479
    const-string v0, "MtkMultiSimSettingController"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    return-void
.end method

.method private blacklist updateDefaultDataForSimMeLock(I)Z
    .registers 12
    .param p1, "subCount"    # I

    .line 245
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimMeLockSupport:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 246
    return v1

    .line 248
    :cond_6
    const/4 v0, 0x0

    .line 249
    .local v0, "lockCount":I
    const/4 v2, 0x0

    .line 250
    .local v2, "unlockCount":I
    const/4 v3, -0x1

    .line 251
    .local v3, "unlockSubId":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mContext:Landroid/content/Context;

    const-string v5, "phone"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/TelephonyManager;

    .line 252
    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v4

    .line 254
    .local v4, "phoneCount":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_18
    const/4 v6, 0x1

    if-ge v5, v4, :cond_cc

    .line 255
    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mContext:Landroid/content/Context;

    invoke-static {v7, v5}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorUtil;->isActiveSub(Landroid/content/Context;I)Z

    move-result v7

    const-string v8, "slot "

    if-nez v7, :cond_41

    .line 256
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " has no active sub, ignore it."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 257
    goto/16 :goto_c8

    .line 259
    :cond_41
    iget v7, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    const/4 v9, 0x2

    if-ne v7, v9, :cond_6d

    .line 260
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v7

    .line 261
    invoke-virtual {v7, v5}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getSimOnOffState(I)I

    move-result v7

    const/16 v9, 0xa

    if-ne v7, v9, :cond_6d

    .line 262
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " is closed sub(mtk sim on/off), ignore it."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 263
    goto :goto_c8

    .line 264
    :cond_6d
    iget v7, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    if-ne v7, v6, :cond_96

    .line 265
    invoke-static {v5}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v7

    invoke-direct {p0, v7}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->isRadioOffBySimManagement(I)Z

    move-result v7

    if-eqz v7, :cond_96

    .line 266
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " is closed sub(mtk radio on/off), ignore it."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 267
    goto :goto_c8

    .line 270
    :cond_96
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v7

    invoke-virtual {v7, v5}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getShouldServiceCapability(I)I

    move-result v7

    .line 271
    .local v7, "status":I
    packed-switch v7, :pswitch_data_110

    .line 287
    :pswitch_a1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "sim me lock temp sim status:"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, ", wait for next."

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 288
    return v6

    .line 280
    :pswitch_be
    add-int/lit8 v0, v0, 0x1

    .line 281
    goto :goto_c8

    .line 273
    :pswitch_c1
    add-int/lit8 v2, v2, 0x1

    .line 274
    invoke-static {v5}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v3

    .line 275
    nop

    .line 254
    .end local v7    # "status":I
    :goto_c8
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_18

    .line 292
    .end local v5    # "i":I
    :cond_cc
    if-ne v2, v6, :cond_dd

    if-le p1, v2, :cond_dd

    .line 293
    const-string v5, "sim me lock set only unlock sim as default data between multi sims."

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 294
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v5, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    .line 296
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mInitialHandling:Z

    .line 297
    return v6

    .line 298
    :cond_dd
    if-ne p1, v0, :cond_e5

    .line 299
    const-string v1, "sim me lock block set lock sim as default data."

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 300
    return v6

    .line 303
    :cond_e5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "subCount:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", lock:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", unlock:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 304
    return v1

    :pswitch_data_110
    .packed-switch 0x0
        :pswitch_c1
        :pswitch_be
        :pswitch_be
        :pswitch_be
        :pswitch_a1
        :pswitch_be
    .end packed-switch
.end method

.method private blacklist updateDefaultDataForSubSidyLock(I)Z
    .registers 4
    .param p1, "subCount"    # I

    .line 468
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSubsidyLockForOmSupported()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 469
    return v1

    .line 471
    :cond_8
    const/4 v0, 0x1

    if-le p1, v0, :cond_17

    .line 472
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mDataSubSelector:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->getSimSwitchForDSSExt()Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    move-result-object v0

    const/4 v1, -0x1

    invoke-interface {v0, v1}, Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;->checkCapSwitch(I)Z

    move-result v0

    return v0

    .line 474
    :cond_17
    return v1
.end method


# virtual methods
.method protected blacklist autoSetDefaultDataWhenRemoved()Z
    .registers 2

    .line 357
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist carrierConfigReallyLoaded()Z
    .registers 4

    .line 389
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mCarrierConfigsNotLoadedHappened:Z

    .line 390
    .local v0, "notLoaded":Z
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mCarrierConfigsNotLoadedHappened:Z

    .line 391
    if-eqz v0, :cond_d

    .line 392
    const-string v2, "no change but carrier loaded changed, force go on."

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 393
    return v1

    .line 395
    :cond_d
    const/4 v1, 0x1

    return v1
.end method

.method protected blacklist disableDataForNonDefaultNonOpportunisticSubscriptions()V
    .registers 1

    .line 213
    return-void
.end method

.method protected blacklist filterOutClosedSim(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;)V"
        }
    .end annotation

    .line 338
    .local p1, "activeSubInfos":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    iget v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_44

    .line 340
    :cond_a
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 341
    .local v0, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/telephony/SubscriptionInfo;>;"
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    .line 342
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 343
    .local v1, "subInfo":Landroid/telephony/SubscriptionInfo;
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    .line 344
    .local v2, "subId":I
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->isSimClosed(I)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 345
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 346
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sub "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " is closed, remove from active."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 348
    .end local v1    # "subInfo":Landroid/telephony/SubscriptionInfo;
    .end local v2    # "subId":I
    :cond_43
    goto :goto_e

    .line 350
    .end local v0    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/telephony/SubscriptionInfo;>;"
    :cond_44
    return-void
.end method

.method protected blacklist getSimCombinationWarningParams(I)Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;
    .registers 3
    .param p1, "change"    # I

    .line 198
    new-instance v0, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;-><init>(Lcom/android/internal/telephony/MultiSimSettingController;)V

    .line 200
    .local v0, "params":Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;
    return-object v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 149
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_c

    .line 150
    const-string v0, "aosp radio unavailable to clear mSubInfoInitialized, but we needn\'t"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 151
    return-void

    .line 153
    :cond_c
    invoke-super {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->handleMessage(Landroid/os/Message;)V

    .line 154
    return-void
.end method

.method protected blacklist ignoreSetDefaultDataForDataEnabled()Z
    .registers 2

    .line 161
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist isAnySimNotReady(I)Z
    .registers 13
    .param p1, "activeSubCount"    # I

    .line 428
    const/4 v0, 0x0

    .line 429
    .local v0, "simCount":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mContext:Landroid/content/Context;

    const-string v2, "phone"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 430
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v1

    .line 431
    .local v1, "phoneCount":I
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mContext:Landroid/content/Context;

    .line 432
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mContext:Landroid/content/Context;

    .line 433
    invoke-virtual {v4}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v4

    .line 432
    invoke-virtual {v2, v3, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getAvailableSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 435
    .local v2, "availableSubInfos":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 436
    .local v3, "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_28
    const/4 v5, 0x1

    if-ge v4, v1, :cond_b3

    .line 437
    const-string v6, ""

    .line 438
    .local v6, "iccid":Ljava/lang/String;
    if-eqz v3, :cond_33

    .line 439
    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getIccid(I)Ljava/lang/String;

    move-result-object v6

    .line 443
    :cond_33
    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "isAnySimNotReady sim"

    if-eqz v7, :cond_5c

    .line 444
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " not ready, max:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 445
    return v5

    .line 448
    :cond_5c
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x3

    if-le v5, v7, :cond_af

    .line 449
    const/4 v5, 0x1

    .line 450
    .local v5, "isEnabled":Z
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_68
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_ab

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/telephony/SubscriptionInfo;

    .line 451
    .local v9, "subInfo":Landroid/telephony/SubscriptionInfo;
    invoke-virtual {v9}, Landroid/telephony/SubscriptionInfo;->getIccId()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Lcom/android/internal/telephony/uicc/IccUtils;->compareIgnoreTrailingFs(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_aa

    .line 452
    invoke-virtual {v9}, Landroid/telephony/SubscriptionInfo;->areUiccApplicationsEnabled()Z

    move-result v10

    if-eqz v10, :cond_8e

    .line 453
    invoke-virtual {v9}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v10

    invoke-direct {p0, v10}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->isSimClosed(I)Z

    move-result v10

    if-eqz v10, :cond_aa

    .line 454
    :cond_8e
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " disabled"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 455
    const/4 v5, 0x0

    .line 456
    goto :goto_ab

    .line 458
    .end local v9    # "subInfo":Landroid/telephony/SubscriptionInfo;
    :cond_aa
    goto :goto_68

    .line 459
    :cond_ab
    :goto_ab
    if-eqz v5, :cond_af

    add-int/lit8 v0, v0, 0x1

    .line 436
    .end local v5    # "isEnabled":Z
    .end local v6    # "iccid":Ljava/lang/String;
    :cond_af
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_28

    .line 463
    .end local v4    # "i":I
    :cond_b3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isAnySimNotReady simCount:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " activeSubCount:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 464
    if-eq p1, v0, :cond_d6

    goto :goto_d7

    :cond_d6
    const/4 v5, 0x0

    :goto_d7
    return v5
.end method

.method protected blacklist onMultiSimConfigChanged(I)V
    .registers 7
    .param p1, "activeModems"    # I

    .line 182
    invoke-super {p0, p1}, Lcom/android/internal/telephony/MultiSimSettingController;->onMultiSimConfigChanged(I)V

    .line 185
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1f

    .line 186
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getCommandsInterfaces()[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v0

    .line 187
    .local v0, "cis":[Lcom/android/internal/telephony/CommandsInterface;
    iget v1, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mActiveModemCount:I

    .local v1, "i":I
    :goto_e
    if-ge v1, p1, :cond_1c

    .line 189
    aget-object v2, v0, v1

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-virtual {v2, p0, v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimPower(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 187
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 192
    .end local v1    # "i":I
    :cond_1c
    array-length v1, v0

    iput v1, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mActiveModemCount:I

    .line 194
    .end local v0    # "cis":[Lcom/android/internal/telephony/CommandsInterface;
    :cond_1f
    return-void
.end method

.method protected blacklist skipSpecificClosedSim(I)Z
    .registers 5
    .param p1, "activeSubId"    # I

    .line 171
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mSimCloseMode:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_12

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->isSimClosed(I)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 172
    const-string v0, "mtk sim on/off feature used, ignore closed sim carrier loaded event."

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->log(Ljava/lang/String;)V

    .line 173
    return v2

    .line 176
    :cond_12
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->mCarrierConfigsNotLoadedHappened:Z

    .line 177
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist specificPreprocessForSubList(Ljava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;)Z"
        }
    .end annotation

    .line 365
    .local p1, "activeSubInfos":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 368
    .local v0, "activeSubCount":I
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->isAnySimNotReady(I)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_c

    return v2

    .line 371
    :cond_c
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->updateDefaultDataForSimMeLock(I)Z

    move-result v1

    if-eqz v1, :cond_13

    return v2

    .line 374
    :cond_13
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->updateDefaultDataForSubSidyLock(I)Z

    move-result v1

    if-eqz v1, :cond_1a

    return v2

    .line 376
    :cond_1a
    const/4 v1, 0x0

    return v1
.end method
