.class public Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;
.super Ljava/lang/Object;
.source "AscSoftwareUpdatePreventionPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AscSoftwareUpdatePreventionPolicy"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 32
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method


# virtual methods
.method public set(Z)V
    .registers 4

    .line 36
    iget-object v0, p0, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 38
    iget-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAscSoftwareUpdatePreventionState:Z

    if-ne v1, p1, :cond_12

    .line 39
    sget-object p0, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->TAG:Ljava/lang/String;

    const-string p1, "setFOTAPreventionState new value equals to previous one."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 44
    :cond_12
    :try_start_12
    iget-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFOTAPreventionState:Z

    invoke-virtual {p0, v1, p1}, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->setFotaProtectionBasedOnMostRestrictiveState(ZZ)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_17} :catch_35

    .line 49
    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAscSoftwareUpdatePreventionState:Z

    .line 50
    iget-object p0, p0, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 51
    sget-object p0, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ASC software update prevention state successfully set to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 46
    :catch_35
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "ASC software update prevention state could not be set"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setFotaProtectionBasedOnMostRestrictiveState(ZZ)V
    .registers 3

    if-nez p1, :cond_7

    if-eqz p2, :cond_5

    goto :goto_7

    :cond_5
    const/4 p1, 0x0

    goto :goto_8

    :cond_7
    :goto_7
    const/4 p1, 0x1

    .line 69
    :goto_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setFotaProtection(Z)V

    return-void
.end method
