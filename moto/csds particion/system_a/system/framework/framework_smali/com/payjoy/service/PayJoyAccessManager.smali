.class public Lcom/payjoy/service/PayJoyAccessManager;
.super Ljava/lang/Object;
.source "PayJoyAccessManager.java"


# static fields
.field public static final blacklist PAYJOY_CONTROL_STATE_FALSE:I = -0x1

.field public static final blacklist PAYJOY_CONTROL_STATE_TRUE:I = 0x1

.field public static final blacklist PAYJOY_CONTROL_STATE_UNKNOWN:I


# instance fields
.field private blacklist mService:Lcom/payjoy/service/IPayJoyAccessService;


# direct methods
.method public constructor blacklist <init>(Lcom/payjoy/service/IPayJoyAccessService;)V
    .registers 2
    .param p1, "service"    # Lcom/payjoy/service/IPayJoyAccessService;

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-object p1, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    .line 75
    return-void
.end method

.method public static greylist enableAccess(Landroid/content/Context;)I
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 68
    const/4 v0, -0x1

    return v0
.end method

.method public static greylist getInstance(Landroid/content/Context;)Lcom/payjoy/service/PayJoyAccessManager;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .line 37
    nop

    .line 38
    const-string v0, "payjoy_access_service"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/payjoy/service/PayJoyAccessManager;

    .line 39
    .local v0, "manager":Lcom/payjoy/service/PayJoyAccessManager;
    if-eqz v0, :cond_c

    .line 43
    return-object v0

    .line 41
    :cond_c
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to get PayJoyAccessService"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static greylist isAccessSupported(Landroid/content/Context;)Z
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 55
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public greylist closeFloatingWindows([I)Z
    .registers 4
    .param p1, "modesToRemove"    # [I

    .line 251
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0, p1}, Lcom/payjoy/service/IPayJoyAccessService;->closeFloatingWindows([I)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 252
    :catch_7
    move-exception v0

    .line 253
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist dumpPayJoyDataBlock()V
    .registers 3

    .line 209
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0}, Lcom/payjoy/service/IPayJoyAccessService;->dumpPayJoyDataBlock()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 212
    nop

    .line 213
    return-void

    .line 210
    :catch_7
    move-exception v0

    .line 211
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist enableDebuggingFeature()V
    .registers 3

    .line 197
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0}, Lcom/payjoy/service/IPayJoyAccessService;->enableDebuggingFeature()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 200
    nop

    .line 201
    return-void

    .line 198
    :catch_7
    move-exception v0

    .line 199
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist erasePayJoyDataBlock()V
    .registers 3

    .line 224
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0}, Lcom/payjoy/service/IPayJoyAccessService;->erasePayJoyDataBlock()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 227
    nop

    .line 228
    return-void

    .line 225
    :catch_7
    move-exception v0

    .line 226
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist getAppOpPermissionPackages(Ljava/lang/String;)[Ljava/lang/String;
    .registers 4
    .param p1, "permissionName"    # Ljava/lang/String;

    .line 185
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0, p1}, Lcom/payjoy/service/IPayJoyAccessService;->getAppOpPermissionPackages(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 186
    :catch_7
    move-exception v0

    .line 187
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist getPayJoyControlState()I
    .registers 3

    .line 108
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0}, Lcom/payjoy/service/IPayJoyAccessService;->getPayJoyControlState()I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 109
    :catch_7
    move-exception v0

    .line 110
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist getPayJoyDataLocation()I
    .registers 3

    .line 242
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0}, Lcom/payjoy/service/IPayJoyAccessService;->getPayJoyDataLocation()I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 243
    :catch_7
    move-exception v0

    .line 244
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist getPayJoyDataVersion()I
    .registers 3

    .line 233
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0}, Lcom/payjoy/service/IPayJoyAccessService;->getPayJoyDataVersion()I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 234
    :catch_7
    move-exception v0

    .line 235
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist getPersistedCountryCode(I)Ljava/lang/String;
    .registers 4
    .param p1, "slot"    # I

    .line 140
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0, p1}, Lcom/payjoy/service/IPayJoyAccessService;->getPersistedCountryCode(I)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 141
    :catch_7
    move-exception v0

    .line 142
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist getVersion()Ljava/lang/String;
    .registers 3

    .line 91
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0}, Lcom/payjoy/service/IPayJoyAccessService;->getVersion()Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 92
    :catch_7
    move-exception v0

    .line 93
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist setPayJoyAppAsDeviceOwner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "ownerName"    # Ljava/lang/String;

    .line 165
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0, p1, p2, p3}, Lcom/payjoy/service/IPayJoyAccessService;->setPayJoyAppAsDeviceOwner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 167
    :catch_7
    move-exception v0

    .line 168
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist setPayJoyControlState(I)I
    .registers 4
    .param p1, "state"    # I

    .line 125
    :try_start_0
    iget-object v0, p0, Lcom/payjoy/service/PayJoyAccessManager;->mService:Lcom/payjoy/service/IPayJoyAccessService;

    invoke-interface {v0, p1}, Lcom/payjoy/service/IPayJoyAccessService;->setPayJoyControlState(I)I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 126
    :catch_7
    move-exception v0

    .line 127
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method
