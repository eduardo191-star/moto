.class public Lcom/motorola/server/enterprise/system/FDRPolicy;
.super Ljava/lang/Object;
.source "FDRPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "FDRPolicy"


# instance fields
.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private convertStateToValue(Z)I
    .registers 2

    if-eqz p1, :cond_9

    .line 132
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result p0

    goto :goto_f

    .line 133
    :cond_9
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result p0

    :goto_f
    return p0
.end method

.method private convertValueToState(I)Z
    .registers 2

    .line 137
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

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

.method private getGoogleFDRPreventionState()Z
    .registers 4

    .line 83
    const-string v0, "getGoogleFDRPreventionState"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 85
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 86
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getFdrGooglePropertyName()Ljava/lang/String;

    move-result-object v0

    .line 87
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 89
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 87
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 90
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 127
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 128
    sget-object p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public getMotoFDRPreventionState()Z
    .registers 4

    .line 66
    const-string v0, "getMotoFDRPreventionState"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 68
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_d

    const/4 p0, 0x0

    return p0

    .line 72
    :cond_d
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 73
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getFdrCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 74
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 76
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 74
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 77
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 7

    .line 96
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 101
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 102
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getFdrCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 104
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->getMotoFDRPreventionState()Z

    move-result v1

    if-eqz v1, :cond_45

    .line 105
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    const/4 v3, 0x0

    .line 107
    invoke-direct {p0, v3}, Lcom/motorola/server/enterprise/system/FDRPolicy;->convertStateToValue(Z)I

    move-result v4
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_1c} :catch_37

    .line 109
    :try_start_1c
    iget-object v5, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v5, v0, v4}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_21
    .catchall {:try_start_1c .. :try_end_21} :catchall_39

    .line 112
    :try_start_21
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 115
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->getGoogleFDRPreventionState()Z

    move-result v0

    if-nez v0, :cond_45

    .line 116
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0, v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setFdrProtection(Z)V

    .line 117
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const-string v0, "no_factory_reset"

    invoke-virtual {p0, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    goto :goto_45

    :catch_37
    move-exception p0

    goto :goto_3e

    :catchall_39
    move-exception p0

    .line 112
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 113
    throw p0
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_3e} :catch_37

    .line 122
    :goto_3e
    sget-object v0, Lcom/motorola/server/enterprise/system/FDRPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Cannot reset fdr policy"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_45
    :goto_45
    return-void
.end method

.method public setFDRPreventionState(Z)V
    .registers 7

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFDRPreventionState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 30
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_1b

    return-void

    .line 34
    :cond_1b
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 35
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getFdrCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 37
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->getMotoFDRPreventionState()Z

    move-result v1

    if-ne v1, p1, :cond_2d

    .line 38
    const-string p1, "New value equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/FDRPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 42
    :cond_2d
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 44
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/FDRPolicy;->convertStateToValue(Z)I

    move-result v3

    .line 46
    :try_start_35
    iget-object v4, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v4, v0, v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_3a
    .catchall {:try_start_35 .. :try_end_3a} :catchall_55

    .line 48
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-nez p1, :cond_47

    .line 51
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->getGoogleFDRPreventionState()Z

    move-result v0

    if-nez v0, :cond_47

    const/4 v0, 0x1

    goto :goto_48

    :cond_47
    const/4 v0, 0x0

    :goto_48
    if-nez p1, :cond_4c

    if-eqz v0, :cond_54

    .line 56
    :cond_4c
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/FDRPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const-string v0, "no_factory_reset"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    :cond_54
    return-void

    :catchall_55
    move-exception p0

    .line 48
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 49
    throw p0
.end method
