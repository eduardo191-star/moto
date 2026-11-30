.class public Lcom/motorola/server/enterprise/system/ChargingControlPolicy;
.super Ljava/lang/Object;
.source "ChargingControlPolicy.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const-class v0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->LOG_TAG:Ljava/lang/String;

    .line 26
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->mContext:Landroid/content/Context;

    .line 27
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private getRestrictionSetting(Ljava/lang/String;)I
    .registers 3

    .line 81
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private putRestrictionSetting(ILjava/lang/String;)V
    .registers 5

    .line 72
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 74
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p2, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_d

    .line 76
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_d
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 77
    throw p0
.end method

.method private slogd(Ljava/lang/String;)V
    .registers 3

    .line 86
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 87
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public getChargingControl(I)I
    .registers 3

    if-eqz p1, :cond_18

    const/4 v0, 0x1

    if-ne p1, v0, :cond_10

    .line 57
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 58
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getOptzChargControlPropertyName()Ljava/lang/String;

    move-result-object p1

    .line 57
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->getRestrictionSetting(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 60
    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Could not recognize feature"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 54
    :cond_18
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 55
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getOverChargProtControlPropertyName()Ljava/lang/String;

    move-result-object p1

    .line 54
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->getRestrictionSetting(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 3

    .line 65
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 66
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getOverChargProtControlPropertyName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    .line 65
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->putRestrictionSetting(ILjava/lang/String;)V

    .line 67
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 68
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getOptzChargControlPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 67
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->putRestrictionSetting(ILjava/lang/String;)V

    return-void
.end method

.method public setChargingControl(II)V
    .registers 5

    const/4 v0, 0x1

    if-lt p2, v0, :cond_27

    const/4 v1, 0x3

    if-le p2, v1, :cond_7

    goto :goto_27

    :cond_7
    if-eqz p1, :cond_1d

    if-ne p1, v0, :cond_15

    .line 42
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 43
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getOptzChargControlPropertyName()Ljava/lang/String;

    move-result-object p1

    .line 42
    invoke-direct {p0, p2, p1}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->putRestrictionSetting(ILjava/lang/String;)V

    goto :goto_26

    .line 46
    :cond_15
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Could not recognize feature"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 38
    :cond_1d
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 39
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getOverChargProtControlPropertyName()Ljava/lang/String;

    move-result-object p1

    .line 38
    invoke-direct {p0, p2, p1}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->putRestrictionSetting(ILjava/lang/String;)V

    :goto_26
    return-void

    .line 32
    :cond_27
    :goto_27
    const-string p1, "invalid input for setChargingControl"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method
