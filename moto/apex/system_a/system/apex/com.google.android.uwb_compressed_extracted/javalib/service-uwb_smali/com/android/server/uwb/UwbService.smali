.class public Lcom/android/server/uwb/UwbService;
.super Lcom/android/server/SystemService;
.source "UwbService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UwbService"


# instance fields
.field private final mImpl:Lcom/android/server/uwb/UwbServiceImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 35
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 36
    new-instance v0, Lcom/android/server/uwb/UwbServiceImpl;

    new-instance v1, Lcom/android/server/uwb/UwbInjector;

    new-instance v2, Lcom/android/server/uwb/UwbContext;

    invoke-direct {v2, p1}, Lcom/android/server/uwb/UwbContext;-><init>(Landroid/content/Context;)V

    invoke-direct {v1, v2}, Lcom/android/server/uwb/UwbInjector;-><init>(Lcom/android/server/uwb/UwbContext;)V

    invoke-direct {v0, p1, v1}, Lcom/android/server/uwb/UwbServiceImpl;-><init>(Landroid/content/Context;Lcom/android/server/uwb/UwbInjector;)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbService;->mImpl:Lcom/android/server/uwb/UwbServiceImpl;

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_9

    .line 48
    iget-object p0, p0, Lcom/android/server/uwb/UwbService;->mImpl:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceImpl;->initialize()V

    :cond_9
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 41
    const-string v0, "UwbService"

    const-string v1, "Registering uwb"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    const-string v0, "uwb"

    iget-object v1, p0, Lcom/android/server/uwb/UwbService;->mImpl:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method

.method public onUserSwitching(Lcom/android/server/SystemService$TargetUser;Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    .line 54
    iget-object p0, p0, Lcom/android/server/uwb/UwbService;->mImpl:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-virtual {p2}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceImpl;->handleUserSwitch(I)V

    return-void
.end method

.method public onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V
    .registers 2

    .line 59
    iget-object p0, p0, Lcom/android/server/uwb/UwbService;->mImpl:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceImpl;->handleUserUnlock(I)V

    return-void
.end method
