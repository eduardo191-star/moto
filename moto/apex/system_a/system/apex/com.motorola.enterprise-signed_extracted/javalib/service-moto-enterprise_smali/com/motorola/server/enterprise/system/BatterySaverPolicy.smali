.class public Lcom/motorola/server/enterprise/system/BatterySaverPolicy;
.super Ljava/lang/Object;
.source "BatterySaverPolicy.java"


# static fields
.field private static final CLASS_TAG:Ljava/lang/String;


# instance fields
.field private final DISABLE_POLICY:I

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private mPowerManager:Landroid/os/PowerManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - BatterySaverPolicy"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->CLASS_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->DISABLE_POLICY:I

    .line 34
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mContext:Landroid/content/Context;

    .line 35
    const-string v0, "power"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mPowerManager:Landroid/os/PowerManager;

    .line 36
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private convertStateToValue(Z)I
    .registers 2

    if-eqz p1, :cond_9

    .line 97
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result p0

    goto :goto_f

    .line 98
    :cond_9
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result p0

    :goto_f
    return p0
.end method

.method private putGlobalSetting(Ljava/lang/String;I)V
    .registers 3

    .line 86
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method


# virtual methods
.method public isBatterySaverDisallowed(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 4

    .line 90
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_1c

    .line 91
    sget-object p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->CLASS_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isBatterySaverDisallowed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBatterySaverPolicyState:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    :cond_1c
    iget-boolean p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBatterySaverPolicyState:Z

    return p0
.end method

.method public reset()V
    .registers 5

    .line 72
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 74
    :try_start_4
    iget-object v2, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 75
    invoke-virtual {v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDisallowBatterySaverPropertyName()Ljava/lang/String;

    move-result-object v2

    .line 77
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putSecureSettingInt(Ljava/lang/String;I)V
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_14

    .line 81
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_14
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 82
    throw p0
.end method

.method public setDisallowBatterySaver(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 10

    .line 40
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_1a

    .line 41
    sget-object v0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->CLASS_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDisallowBatterySaver: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    :cond_1a
    iget-boolean v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBatterySaverPolicyState:Z

    if-ne v0, p1, :cond_26

    .line 45
    sget-object p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->CLASS_TAG:Ljava/lang/String;

    const-string p1, "setDisallowBatterySaver new value is equals to old one"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 49
    :cond_26
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 50
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDisallowBatterySaverPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 51
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->convertStateToValue(Z)I

    move-result v1

    .line 53
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 55
    :try_start_34
    iget-object v4, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mPowerManager:Landroid/os/PowerManager;

    invoke-virtual {v4}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_47

    .line 56
    iget-object v4, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mPowerManager:Landroid/os/PowerManager;

    xor-int/lit8 v6, p1, 0x1

    invoke-virtual {v4, v6}, Landroid/os/PowerManager;->setPowerSaveModeEnabled(Z)Z

    goto :goto_47

    :catchall_45
    move-exception p0

    goto :goto_5e

    :cond_47
    :goto_47
    if-eqz p1, :cond_53

    .line 59
    const-string v4, "low_power"

    invoke-direct {p0, v4, v5}, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->putGlobalSetting(Ljava/lang/String;I)V

    .line 60
    const-string v4, "low_power_sticky"

    invoke-direct {p0, v4, v5}, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->putGlobalSetting(Ljava/lang/String;I)V

    .line 62
    :cond_53
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v0, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putSecureSettingInt(Ljava/lang/String;I)V
    :try_end_58
    .catchall {:try_start_34 .. :try_end_58} :catchall_45

    .line 66
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 68
    iput-boolean p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBatterySaverPolicyState:Z

    return-void

    .line 66
    :goto_5e
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 67
    throw p0
.end method
