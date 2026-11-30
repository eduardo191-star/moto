.class public Lcom/payjoy/service/MotoPayJoyDynamicManager;
.super Ljava/lang/Object;
.source "MotoPayJoyDynamicManager.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MotoPayJoyDynamicManager"


# instance fields
.field private blacklist mService:Lcom/payjoy/service/IMotoPayJoyDynamicManager;


# direct methods
.method public constructor blacklist <init>(Lcom/payjoy/service/IMotoPayJoyDynamicManager;)V
    .registers 2
    .param p1, "service"    # Lcom/payjoy/service/IMotoPayJoyDynamicManager;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/payjoy/service/MotoPayJoyDynamicManager;->mService:Lcom/payjoy/service/IMotoPayJoyDynamicManager;

    .line 41
    return-void
.end method

.method public static greylist getInstance(Landroid/content/Context;)Lcom/payjoy/service/MotoPayJoyDynamicManager;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .line 29
    nop

    .line 30
    const-string v0, "moto_payjoy_dynamic"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/payjoy/service/MotoPayJoyDynamicManager;

    .line 31
    .local v0, "manager":Lcom/payjoy/service/MotoPayJoyDynamicManager;
    if-eqz v0, :cond_c

    .line 35
    return-object v0

    .line 33
    :cond_c
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to get MotoPayJoyDynamicManagerService"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public greylist enableAccess()V
    .registers 3

    .line 55
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/MotoPayJoyDynamicManager;->mService:Lcom/payjoy/service/IMotoPayJoyDynamicManager;

    invoke-interface {v0}, Lcom/payjoy/service/IMotoPayJoyDynamicManager;->enableAccess()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 58
    nop

    .line 59
    return-void

    .line 56
    :catch_7
    move-exception v0

    .line 57
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist isAccessSupported()Z
    .registers 3

    .line 46
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/MotoPayJoyDynamicManager;->mService:Lcom/payjoy/service/IMotoPayJoyDynamicManager;

    invoke-interface {v0}, Lcom/payjoy/service/IMotoPayJoyDynamicManager;->isAccessSupported()Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 47
    :catch_7
    move-exception v0

    .line 48
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method
