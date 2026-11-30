.class public Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetGridLayoutImpl;
.super Ljava/lang/Object;
.source "SetGridLayoutImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetGridLayout;


# instance fields
.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetGridLayoutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetGridLayoutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private setGridLayout(Ljava/lang/String;)V
    .registers 5

    .line 31
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetGridLayoutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 35
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 37
    :try_start_b
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetGridLayoutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setGridLayout(Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_10} :catch_16
    .catchall {:try_start_b .. :try_end_10} :catchall_14

    .line 42
    :goto_10
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_1f

    :catchall_14
    move-exception p0

    goto :goto_20

    :catch_16
    move-exception p0

    .line 40
    :try_start_17
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Set Grid Layout exception: "

    invoke-static {p1, v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1e
    .catchall {:try_start_17 .. :try_end_1e} :catchall_14

    goto :goto_10

    :goto_1f
    return-void

    .line 42
    :goto_20
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 43
    throw p0
.end method


# virtual methods
.method public execute(Ljava/lang/String;)V
    .registers 2

    .line 27
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetGridLayoutImpl;->setGridLayout(Ljava/lang/String;)V

    return-void
.end method
