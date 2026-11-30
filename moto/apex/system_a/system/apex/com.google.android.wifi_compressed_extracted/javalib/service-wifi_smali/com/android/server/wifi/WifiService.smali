.class public final Lcom/android/server/wifi/WifiService;
.super Lcom/android/server/SystemService;
.source "WifiService.java"


# static fields
.field public static final NOTIFICATION_APM_ALERTS:Ljava/lang/String; = "APM_ALERTS"

.field public static final NOTIFICATION_NETWORK_ALERTS:Ljava/lang/String; = "NETWORK_ALERTS"

.field public static final NOTIFICATION_NETWORK_AVAILABLE:Ljava/lang/String; = "NETWORK_AVAILABLE"

.field public static final NOTIFICATION_NETWORK_STATUS:Ljava/lang/String; = "NETWORK_STATUS"

.field private static final TAG:Ljava/lang/String; = "WifiService"


# instance fields
.field private final mImpl:Lcom/android/server/wifi/WifiServiceImpl;

.field private final mWifiContext:Landroid/net/wifi/WifiContext;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 42
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 43
    new-instance v0, Landroid/net/wifi/WifiContext;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiContext;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiService;->mWifiContext:Landroid/net/wifi/WifiContext;

    .line 44
    new-instance p1, Lcom/android/server/wifi/WifiInjector;

    invoke-direct {p1, v0}, Lcom/android/server/wifi/WifiInjector;-><init>(Landroid/net/wifi/WifiContext;)V

    .line 45
    new-instance v1, Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {v1, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl;-><init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiInjector;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiService;->mImpl:Lcom/android/server/wifi/WifiServiceImpl;

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_a

    .line 57
    iget-object p0, p0, Lcom/android/server/wifi/WifiService;->mImpl:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl;->checkAndStartWifi()V

    return-void

    :cond_a
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_13

    .line 59
    iget-object p0, p0, Lcom/android/server/wifi/WifiService;->mImpl:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl;->handleBootCompleted()V

    :cond_13
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 50
    const-string v0, "WifiService"

    const-string v1, "Registering wifi"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    const-string v0, "wifi"

    iget-object v1, p0, Lcom/android/server/wifi/WifiService;->mImpl:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method

.method public onUserStopping(Lcom/android/server/SystemService$TargetUser;)V
    .registers 2

    .line 75
    iget-object p0, p0, Lcom/android/server/wifi/WifiService;->mImpl:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl;->handleUserStop(I)V

    return-void
.end method

.method public onUserSwitching(Lcom/android/server/SystemService$TargetUser;Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    .line 65
    iget-object p0, p0, Lcom/android/server/wifi/WifiService;->mImpl:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {p2}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl;->handleUserSwitch(I)V

    return-void
.end method

.method public onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V
    .registers 2

    .line 70
    iget-object p0, p0, Lcom/android/server/wifi/WifiService;->mImpl:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl;->handleUserUnlock(I)V

    return-void
.end method
