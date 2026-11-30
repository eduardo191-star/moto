.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;
.super Ljava/lang/Object;
.source "FdrProtectionAdapter.java"


# static fields
.field private static final FRP_FLAG:I = 0x83

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    const-class v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->mContext:Landroid/content/Context;

    .line 25
    return-void
.end method


# virtual methods
.method public getCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 28
    const-string v0, "fdr_motorola"

    return-object v0
.end method

.method public getFdrProtection(Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;)Z
    .registers 6
    .param p1, "Dpm"    # Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 51
    sget-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getFdrProtection"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    const/4 v0, 0x0

    :try_start_8
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->getFdrAidlService()Lmotorola/hardware/fdrcontrol/IFdrControl;

    move-result-object v1

    if-eqz v1, :cond_1e

    .line 55
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->getFdrAidlService()Lmotorola/hardware/fdrcontrol/IFdrControl;

    move-result-object v1

    invoke-interface {v1}, Lmotorola/hardware/fdrcontrol/IFdrControl;->isFdrProtectionEnabled()I

    move-result v1
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_16} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_16} :catch_1a

    if-nez v1, :cond_19

    const/4 v0, 0x1

    :cond_19
    return v0

    .line 62
    :catch_1a
    move-exception v1

    goto :goto_1f

    .line 59
    :catch_1c
    move-exception v0

    goto :goto_28

    .line 57
    :cond_1e
    return v0

    .line 62
    :goto_1f
    nop

    .line 63
    .local v1, "ex":Ljava/lang/Exception;
    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Error getting Fdr protection"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    return v0

    .line 59
    .end local v1    # "ex":Ljava/lang/Exception;
    :goto_28
    nop

    .line 60
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Error accessing FdrControl HAL"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    throw v0
.end method

.method public getGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 32
    const-string v0, "fdr_google"

    return-object v0
.end method

.method public setFdrProtection(Z)V
    .registers 5
    .param p1, "state"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 36
    sget-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFdrProtection,state = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    :try_start_16
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->getFdrAidlService()Lmotorola/hardware/fdrcontrol/IFdrControl;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 40
    invoke-static {}, Lcom/motorola/server/enterprise/devicepolicyadapter/FdrUtils;->getFdrAidlService()Lmotorola/hardware/fdrcontrol/IFdrControl;

    move-result-object v0

    invoke-interface {v0, p1}, Lmotorola/hardware/fdrcontrol/IFdrControl;->setFdrProtection(Z)I
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_23} :catch_26
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_23} :catch_24

    goto :goto_28

    .line 45
    :catch_24
    move-exception v0

    goto :goto_29

    .line 42
    :catch_26
    move-exception v0

    goto :goto_32

    .line 47
    :cond_28
    :goto_28
    goto :goto_31

    .line 45
    :goto_29
    nop

    .line 46
    .local v0, "ex":Ljava/lang/Exception;
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Error setting FDR protection"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_31
    return-void

    .line 42
    :goto_32
    nop

    .line 43
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FdrProtectionAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Error accessing FdrControl HAL"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 44
    throw v0
.end method
