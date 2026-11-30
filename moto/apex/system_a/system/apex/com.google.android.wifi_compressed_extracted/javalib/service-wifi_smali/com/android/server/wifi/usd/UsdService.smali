.class public Lcom/android/server/wifi/usd/UsdService;
.super Lcom/android/server/SystemService;
.source "UsdService.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field final mUsdServiceImpl:Lcom/android/server/wifi/usd/UsdServiceImpl;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 34
    const-class v0, Lcom/android/server/wifi/usd/UsdService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/usd/UsdService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 38
    new-instance v0, Landroid/net/wifi/WifiContext;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiContext;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance p1, Lcom/android/server/wifi/usd/UsdServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/server/wifi/usd/UsdServiceImpl;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdService;->mUsdServiceImpl:Lcom/android/server/wifi/usd/UsdServiceImpl;

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    .line 53
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_28

    :cond_7
    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_1f

    .line 57
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    if-nez p1, :cond_19

    .line 59
    sget-object p0, Lcom/android/server/wifi/usd/UsdService;->TAG:Ljava/lang/String;

    const-string p1, "onBootPhase(PHASE_SYSTEM_SERVICES_READY): NULL injector!"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 62
    :cond_19
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdService;->mUsdServiceImpl:Lcom/android/server/wifi/usd/UsdServiceImpl;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/usd/UsdServiceImpl;->start(Lcom/android/server/wifi/WifiInjector;)V

    return-void

    :cond_1f
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_28

    .line 64
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdService;->mUsdServiceImpl:Lcom/android/server/wifi/usd/UsdServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdServiceImpl;->startLate()V

    :cond_28
    :goto_28
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 44
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 47
    :cond_7
    sget-object v0, Lcom/android/server/wifi/usd/UsdService;->TAG:Ljava/lang/String;

    const-string v1, "Registering wifi_usd"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    const-string v0, "wifi_usd"

    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdService;->mUsdServiceImpl:Lcom/android/server/wifi/usd/UsdServiceImpl;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method
