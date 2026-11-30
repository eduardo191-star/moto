.class Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;
.super Ljava/lang/Object;
.source "HardwareAdapter.java"


# static fields
.field private static INSTANCE:Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;


# instance fields
.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    invoke-static {}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getInstance()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method static getInstance()Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;
    .registers 1

    .line 22
    sget-object v0, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->INSTANCE:Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;

    if-nez v0, :cond_b

    .line 23
    new-instance v0, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->INSTANCE:Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;

    .line 26
    :cond_b
    sget-object v0, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->INSTANCE:Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;

    return-object v0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method


# virtual methods
.method getSerialNumber()Ljava/lang/String;
    .registers 3

    .line 38
    invoke-direct {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_9

    .line 39
    const-string p0, ""

    return-object p0

    .line 44
    :cond_9
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 46
    :try_start_d
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getSerialNumber()Ljava/lang/String;

    move-result-object p0
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_17

    .line 48
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_17
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 49
    throw p0
.end method

.method isSecureHardware()Z
    .registers 2

    .line 30
    invoke-direct {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 34
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/HardwareAdapter;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isSecureHardware()Z

    move-result p0

    return p0
.end method
