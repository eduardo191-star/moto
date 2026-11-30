.class public Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;
.super Ljava/lang/Object;
.source "DisplayCustomizationImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;


# static fields
.field private static final TAG:Ljava/lang/String; = "DisplayCustomizationImpl"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;->mContext:Landroid/content/Context;

    .line 33
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private intArrayToIntegerList([I)Ljava/util/List;
    .registers 2

    .line 69
    invoke-static {p1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAvailableDisplayDensityValues()Ljava/util/List;
    .registers 4

    .line 52
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_c

    .line 53
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 56
    :cond_c
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 57
    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 58
    invoke-virtual {v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getAvailableDisplayDensityValues()[I

    move-result-object v2

    .line 57
    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;->intArrayToIntegerList([I)Ljava/util/List;

    move-result-object p0

    .line 59
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0
.end method

.method public setDisplaySize(I)V
    .registers 6

    .line 38
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 41
    :try_start_4
    invoke-static {}, Landroid/view/WindowManagerGlobal;->getWindowManagerService()Landroid/view/IWindowManager;

    move-result-object v2

    .line 42
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getDisplayId()I

    move-result p0

    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v3

    invoke-interface {v2, p0, p1, v3}, Landroid/view/IWindowManager;->setForcedDisplayDensityForUser(III)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_15} :catch_16

    goto :goto_1e

    :catch_16
    move-exception p0

    .line 44
    sget-object p1, Lcom/motorola/server/enterprise/customization/displayandtext/gateways/DisplayCustomizationImpl;->TAG:Ljava/lang/String;

    const-string v2, "Unable to clear forced display density setting"

    invoke-static {p1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 47
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method
