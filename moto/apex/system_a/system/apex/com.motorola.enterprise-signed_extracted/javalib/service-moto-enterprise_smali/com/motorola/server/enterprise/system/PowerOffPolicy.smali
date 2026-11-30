.class public Lcom/motorola/server/enterprise/system/PowerOffPolicy;
.super Ljava/lang/Object;
.source "PowerOffPolicy.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-class v0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->LOG_TAG:Ljava/lang/String;

    .line 26
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mContext:Landroid/content/Context;

    .line 28
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private convertStateToValue(Z)I
    .registers 2

    if-eqz p1, :cond_9

    .line 148
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result p0

    goto :goto_f

    .line 149
    :cond_9
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result p0

    :goto_f
    return p0
.end method

.method private convertValueToState(I)Z
    .registers 2

    .line 153
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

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

.method private getGooglePowerOffState()Z
    .registers 4

    .line 84
    const-string v0, "getGooglePowerOffState... "

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 86
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_d

    const/4 p0, 0x0

    return p0

    .line 90
    :cond_d
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 91
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPowerOffGooglePropertyName()Ljava/lang/String;

    move-result-object v0

    .line 92
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 94
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 92
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 96
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 63
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 3

    .line 143
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 144
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private putMotorolaRestriction(Z)V
    .registers 5

    .line 100
    const-string v0, "putMotorolaRestriction"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 102
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 106
    :cond_c
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 107
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPowerOffCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 109
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 111
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->convertStateToValue(Z)I

    move-result p1

    .line 113
    :try_start_1a
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_1f
    .catchall {:try_start_1a .. :try_end_1f} :catchall_23

    .line 116
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_23
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 117
    throw p0
.end method


# virtual methods
.method public getMotoPowerOffState()Z
    .registers 4

    .line 67
    const-string v0, "getMotoPowerOffState... "

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 69
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_d

    const/4 p0, 0x0

    return p0

    .line 73
    :cond_d
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 74
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPowerOffCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 75
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 77
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 75
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 78
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 3

    .line 122
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 127
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->getMotoPowerOffState()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 128
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setPowerOff(Z)V

    const/4 v0, 0x0

    .line 130
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->putMotorolaRestriction(Z)V

    .line 132
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->getGooglePowerOffState()Z

    move-result v0

    if-nez v0, :cond_2d

    .line 133
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const-string v1, "no_debugging_features"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->resetParentUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_24} :catch_25

    goto :goto_2d

    :catch_25
    move-exception v0

    .line 138
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Cannot reset power off policy"

    invoke-static {p0, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2d
    :goto_2d
    return-void
.end method

.method public setPowerOffDisabled(Z)V
    .registers 6

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPowerOffDisabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 34
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_1b

    return-void

    .line 38
    :cond_1b
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->getMotoPowerOffState()Z

    move-result v0

    if-ne v0, p1, :cond_27

    .line 39
    const-string p1, "setPowerOffDisabled new value is equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    :cond_27
    xor-int/lit8 v0, p1, 0x1

    .line 45
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setPowerOff(Z)V

    .line 47
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->putMotorolaRestriction(Z)V

    if-nez p1, :cond_3b

    .line 49
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->getGooglePowerOffState()Z

    move-result v1

    if-nez v1, :cond_3b

    const/4 v1, 0x1

    goto :goto_3c

    :cond_3b
    const/4 v1, 0x0

    :goto_3c
    if-nez p1, :cond_40

    if-eqz v1, :cond_49

    .line 54
    :cond_40
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const-string v2, "no_debugging_features"

    const-string v3, "power_off"

    invoke-virtual {v1, v2, p1, v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    .line 59
    :cond_49
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Power Off state successfully set to "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void
.end method
