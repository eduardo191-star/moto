.class public Lcom/motorola/server/enterprise/system/PowerControlPolicy;
.super Ljava/lang/Object;
.source "PowerControlPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PowerControlPolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mPolicyObserver:Landroid/database/ContentObserver;

.field private final mPolicyReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$cCrtnMPmBYdPbC9zoI_FRyTVeHM(Lcom/motorola/server/enterprise/system/PowerControlPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->lambda$shutdown$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetPlugType(Lcom/motorola/server/enterprise/system/PowerControlPolicy;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getPlugType()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mverifyAutoPowerOffPolicy(Lcom/motorola/server/enterprise/system/PowerControlPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->verifyAutoPowerOffPolicy()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smslogd(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 5

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 181
    new-instance v0, Lcom/motorola/server/enterprise/system/PowerControlPolicy$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy$1;-><init>(Lcom/motorola/server/enterprise/system/PowerControlPolicy;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mPolicyReceiver:Landroid/content/BroadcastReceiver;

    .line 199
    new-instance v0, Lcom/motorola/server/enterprise/system/PowerControlPolicy$2;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/system/PowerControlPolicy$2;-><init>(Lcom/motorola/server/enterprise/system/PowerControlPolicy;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mPolicyObserver:Landroid/database/ContentObserver;

    .line 47
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mContext:Landroid/content/Context;

    .line 48
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 49
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 51
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAutoPowerOffState()Z

    move-result p1

    if-eqz p1, :cond_29

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->registerObserverAndReceiver()V

    :cond_29
    return-void
.end method

.method private convertValueToState(I)Z
    .registers 2

    .line 239
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result p0

    if-ne p1, p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 121
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private getPlugType()I
    .registers 1

    .line 214
    const-class p0, Landroid/os/BatteryManagerInternal;

    .line 215
    invoke-static {p0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/BatteryManagerInternal;

    .line 216
    invoke-virtual {p0}, Landroid/os/BatteryManagerInternal;->getPlugType()I

    move-result p0

    return p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 221
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isPowerOffPolicyEnabled()Z
    .registers 4

    .line 225
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 229
    :cond_8
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 230
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPowerOffCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 232
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 233
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 232
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 235
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$shutdown$0()V
    .registers 3

    .line 110
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mContext:Landroid/content/Context;

    const-string v0, "power"

    .line 111
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 112
    invoke-virtual {p0, v0, v1, v0}, Landroid/os/PowerManager;->shutdown(ZLjava/lang/String;Z)V

    return-void
.end method

.method private registerBroadcastReceiver()V
    .registers 7

    .line 140
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 141
    const-string v0, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const/16 v0, 0x3e7

    .line 142
    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 144
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mPolicyReceiver:Landroid/content/BroadcastReceiver;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    return-void
.end method

.method private registerContentObserver()V
    .registers 6

    .line 149
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 153
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 154
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPowerOffCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 156
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 157
    invoke-virtual {v1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 159
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 161
    :try_start_17
    iget-object v3, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mPolicyObserver:Landroid/database/ContentObserver;

    const/4 v4, 0x0

    invoke-virtual {v3, v0, v4, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_23
    .catchall {:try_start_17 .. :try_end_23} :catchall_27

    .line 163
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_27
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 164
    throw p0
.end method

.method private registerObserverAndReceiver()V
    .registers 1

    .line 135
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->registerBroadcastReceiver()V

    .line 136
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->registerContentObserver()V

    return-void
.end method

.method private saveAutoPowerOffPolicy(Z)V
    .registers 3

    .line 125
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setAutoPowerOffState(Z)V

    .line 126
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private savePowerOffCommand()V
    .registers 3

    .line 130
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setPowerOffCommand(Z)V

    .line 131
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private static slogd(Ljava/lang/String;)V
    .registers 2

    .line 243
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 244
    sget-object v0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private unregisterBroadcastReceiver()V
    .registers 2

    .line 177
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mPolicyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method private unregisterContentObserver()V
    .registers 2

    .line 173
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->mPolicyObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method private unregisterObserverAndReceiver()V
    .registers 1

    .line 168
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->unregisterBroadcastReceiver()V

    .line 169
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->unregisterContentObserver()V

    return-void
.end method

.method private verifyAutoPowerOffPolicy()V
    .registers 2

    .line 207
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAutoPowerOffState()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getPlugType()I

    move-result v0

    if-nez v0, :cond_1a

    .line 208
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->isPowerOffPolicyEnabled()Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    .line 209
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->shutdown(Z)V

    :cond_1a
    return-void
.end method


# virtual methods
.method public isAutoBootOnChargeEnforced()Z
    .registers 3

    .line 69
    :try_start_0
    const-string p0, "persist.sys.tksautoboot"

    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 70
    const-string v0, "1"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    goto :goto_16

    :catch_d
    move-exception p0

    .line 72
    sget-object v0, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->TAG:Ljava/lang/String;

    const-string v1, "isAutoBootOnChargeEnforced failed"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    :goto_16
    return p0
.end method

.method public isAutoPowerOffEnabled()Z
    .registers 1

    .line 104
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAutoPowerOffState()Z

    move-result p0

    return p0
.end method

.method public resetAutoBootOnChargePolicy()V
    .registers 2

    const/4 v0, 0x0

    .line 78
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->setAutoBootOnCharge(Z)V

    return-void
.end method

.method public resetAutoPowerOffPolicy()V
    .registers 2

    const/4 v0, 0x0

    .line 117
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->setAutoPowerOff(Z)V

    return-void
.end method

.method public setAutoBootOnCharge(Z)V
    .registers 3

    .line 56
    const-string p0, "persist.sys.tksautoboot"

    if-eqz p1, :cond_c

    .line 57
    :try_start_4
    const-string p1, "1"

    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_19

    :catch_a
    move-exception p0

    goto :goto_12

    .line 59
    :cond_c
    const-string p1, "0"

    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_11} :catch_a

    goto :goto_19

    .line 62
    :goto_12
    sget-object p1, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->TAG:Ljava/lang/String;

    const-string v0, "setAutoBootOnCharge failed"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_19
    return-void
.end method

.method public setAutoPowerOff(Z)V
    .registers 4

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setAutoPowerOff: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->slogd(Ljava/lang/String;)V

    .line 84
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAutoPowerOffState()Z

    move-result v0

    if-ne v0, p1, :cond_24

    .line 85
    const-string p0, "New value equals to previous one."

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->slogd(Ljava/lang/String;)V

    return-void

    :cond_24
    const/4 v0, 0x1

    if-ne v0, p1, :cond_2b

    .line 90
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->registerObserverAndReceiver()V

    goto :goto_3a

    :cond_2b
    if-nez p1, :cond_3a

    .line 91
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getAutoPowerOffState()Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 92
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->unregisterObserverAndReceiver()V

    .line 95
    :cond_3a
    :goto_3a
    const-class v1, Landroid/os/BatteryManagerInternal;

    .line 96
    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/BatteryManagerInternal;

    .line 97
    invoke-virtual {v1, v0}, Landroid/os/BatteryManagerInternal;->resetBattery(Z)V

    .line 99
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->saveAutoPowerOffPolicy(Z)V

    .line 100
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->verifyAutoPowerOffPolicy()V

    return-void
.end method

.method public shutdown(Z)V
    .registers 3

    if-eqz p1, :cond_5

    .line 108
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->savePowerOffCommand()V

    .line 109
    :cond_5
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/motorola/server/enterprise/system/PowerControlPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/system/PowerControlPolicy;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 113
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
