.class public Lcom/motorola/server/enterprise/adapter/HardwareAdapter;
.super Ljava/lang/Object;
.source "HardwareAdapter.java"


# static fields
.field private static INSTANCE:Lcom/motorola/server/enterprise/adapter/HardwareAdapter;


# instance fields
.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method public static getInstance()Lcom/motorola/server/enterprise/adapter/HardwareAdapter;
    .registers 1

    .line 23
    sget-object v0, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->INSTANCE:Lcom/motorola/server/enterprise/adapter/HardwareAdapter;

    if-nez v0, :cond_b

    .line 24
    new-instance v0, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->INSTANCE:Lcom/motorola/server/enterprise/adapter/HardwareAdapter;

    .line 27
    :cond_b
    sget-object v0, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->INSTANCE:Lcom/motorola/server/enterprise/adapter/HardwareAdapter;

    return-object v0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getSerialNumber()Ljava/lang/String;
    .registers 3

    .line 39
    invoke-direct {p0}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_9

    .line 40
    const-string p0, ""

    return-object p0

    .line 45
    :cond_9
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 47
    :try_start_d
    iget-object p0, p0, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getSerialNumber()Ljava/lang/String;

    move-result-object p0
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_17

    .line 49
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_17
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 50
    throw p0
.end method

.method public isSecureHardware()Z
    .registers 2

    .line 31
    invoke-direct {p0}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 35
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isSecureHardware()Z

    move-result p0

    return p0
.end method
