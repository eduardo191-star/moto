.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;
.super Ljava/lang/Object;
.source "FotaProtectionAdapter.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    const-class v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;->mContext:Landroid/content/Context;

    .line 23
    return-void
.end method


# virtual methods
.method public getCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 26
    const-string v0, "fdr_motorola"

    return-object v0
.end method

.method public getFotaProtection()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 50
    const/4 v0, 0x0

    .line 55
    .local v0, "state":Z
    :try_start_1
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->getFdrAidlService()Lmotorola/hardware/fdrcontrol/IFdrControl;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_18

    .line 56
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->getFdrAidlService()Lmotorola/hardware/fdrcontrol/IFdrControl;

    move-result-object v1

    invoke-interface {v1}, Lmotorola/hardware/fdrcontrol/IFdrControl;->isFotaProtectionEnabled()I

    move-result v1
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_10} :catch_16
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_10} :catch_14

    if-nez v1, :cond_13

    const/4 v2, 0x1

    :cond_13
    return v2

    .line 64
    :catch_14
    move-exception v1

    goto :goto_19

    .line 60
    :catch_16
    move-exception v1

    goto :goto_22

    .line 58
    :cond_18
    return v2

    .line 64
    :goto_19
    nop

    .line 65
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Error getting Fota protection"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 68
    .end local v1    # "e":Ljava/lang/Exception;
    return v0

    .line 60
    :goto_22
    nop

    .line 61
    .local v1, "e":Landroid/os/RemoteException;
    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Error accessing FdrControl HAL"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    throw v1
.end method

.method public getGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 30
    const-string v0, "fdr_google"

    return-object v0
.end method

.method public setFotaProtection(Z)V
    .registers 5
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    sget-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFdrProtection,state = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    :try_start_16
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->getFdrAidlService()Lmotorola/hardware/fdrcontrol/IFdrControl;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 38
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->getFdrAidlService()Lmotorola/hardware/fdrcontrol/IFdrControl;

    move-result-object v0

    invoke-interface {v0, p1}, Lmotorola/hardware/fdrcontrol/IFdrControl;->setFotaProtection(Z)I
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_23} :catch_26
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_23} :catch_24

    goto :goto_28

    .line 44
    :catch_24
    move-exception v0

    goto :goto_29

    .line 40
    :catch_26
    move-exception v0

    goto :goto_32

    .line 46
    :cond_28
    :goto_28
    goto :goto_31

    .line 44
    :goto_29
    nop

    .line 45
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Error setting Fota protection"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 47
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_31
    return-void

    .line 40
    :goto_32
    nop

    .line 41
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FotaProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Error accessing FdrControl HAL"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 43
    throw v0
.end method
