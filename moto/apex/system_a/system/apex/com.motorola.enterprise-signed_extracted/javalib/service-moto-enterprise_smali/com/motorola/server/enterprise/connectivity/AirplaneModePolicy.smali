.class public Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;
.super Ljava/lang/Object;
.source "AirplaneModePolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "AirplaneModePolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mUserManager:Landroid/os/UserManager;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/UserManager;)V
    .registers 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mContext:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mUserManager:Landroid/os/UserManager;

    .line 32
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private convertStateToValue(Z)I
    .registers 2

    if-eqz p1, :cond_9

    .line 142
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result p0

    goto :goto_f

    .line 143
    :cond_9
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result p0

    :goto_f
    return p0
.end method

.method private convertValueToState(I)Z
    .registers 2

    .line 147
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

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

.method private getGoogleAirplaneModeState()Z
    .registers 4

    .line 102
    const-string v0, "getGoogleAirplaneModeState"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 104
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_d

    const/4 p0, 0x0

    return p0

    .line 108
    :cond_d
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 109
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getAirplaneModeGooglePropertyName()Ljava/lang/String;

    move-result-object v0

    .line 110
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 113
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 111
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 115
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 151
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 152
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private putMotorolaRestriction(Z)V
    .registers 5

    .line 121
    const-string v0, "putMotorolaRestriction"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 123
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 127
    :cond_c
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 128
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getAirplaneModeCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 130
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 132
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->convertStateToValue(Z)I

    move-result p1

    .line 134
    :try_start_1a
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_1f
    .catchall {:try_start_1a .. :try_end_1f} :catchall_23

    .line 137
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_23
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 138
    throw p0
.end method


# virtual methods
.method public getMotoAirplaneModeState()Z
    .registers 4

    .line 85
    const-string v0, "getMotoAirplaneModeState"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 87
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_d

    const/4 p0, 0x0

    return p0

    .line 91
    :cond_d
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 92
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getAirplaneModeCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 93
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 96
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 94
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 98
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 3

    .line 65
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 70
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->getMotoAirplaneModeState()Z

    move-result v0

    if-eqz v0, :cond_27

    const/4 v0, 0x0

    .line 72
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->putMotorolaRestriction(Z)V

    .line 74
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->getGoogleAirplaneModeState()Z

    move-result v0

    if-nez v0, :cond_27

    .line 75
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const-string v0, "no_airplane_mode"

    invoke-virtual {p0, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->resetParentUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_1e} :catch_1f

    goto :goto_27

    :catch_1f
    move-exception p0

    .line 80
    sget-object v0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Cannot reset AirplaneMode policy"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_27
    :goto_27
    return-void
.end method

.method public setDisallowAirplaneMode(Z)V
    .registers 4

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setDisallowAirplaneMode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 38
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_1b

    return-void

    .line 42
    :cond_1b
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->getMotoAirplaneModeState()Z

    move-result v0

    if-ne v0, p1, :cond_29

    .line 43
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "New value equals to previous one."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 47
    :cond_29
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->putMotorolaRestriction(Z)V

    if-nez p1, :cond_36

    .line 49
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->getGoogleAirplaneModeState()Z

    move-result v0

    if-nez v0, :cond_36

    const/4 v0, 0x1

    goto :goto_37

    :cond_36
    const/4 v0, 0x0

    :goto_37
    if-nez p1, :cond_3b

    if-eqz v0, :cond_44

    .line 53
    :cond_3b
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const-string v0, "no_airplane_mode"

    const-string v1, "airplane_mode_prevention"

    invoke-virtual {p0, v0, p1, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    :cond_44
    return-void
.end method
