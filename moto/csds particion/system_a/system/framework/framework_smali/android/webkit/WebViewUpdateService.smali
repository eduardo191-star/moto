.class public final Landroid/webkit/WebViewUpdateService;
.super Ljava/lang/Object;
.source "WebViewUpdateService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# direct methods
.method private constructor greylist <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static whitelist getAllWebViewPackages()[Landroid/webkit/WebViewProviderInfo;
    .registers 3

    .line 36
    invoke-static {}, Landroid/webkit/Flags;->updateServiceIpcWrapper()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 37
    invoke-static {}, Landroid/webkit/WebViewUpdateManager;->getInstance()Landroid/webkit/WebViewUpdateManager;

    move-result-object v0

    .line 38
    .local v0, "manager":Landroid/webkit/WebViewUpdateManager;
    if-nez v0, :cond_10

    .line 39
    new-array v1, v1, [Landroid/webkit/WebViewProviderInfo;

    return-object v1

    .line 41
    :cond_10
    invoke-virtual {v0}, Landroid/webkit/WebViewUpdateManager;->getAllWebViewPackages()[Landroid/webkit/WebViewProviderInfo;

    move-result-object v1

    return-object v1

    .line 43
    .end local v0    # "manager":Landroid/webkit/WebViewUpdateManager;
    :cond_15
    invoke-static {}, Landroid/webkit/WebViewUpdateService;->getUpdateService()Landroid/webkit/IWebViewUpdateService;

    move-result-object v0

    .line 44
    .local v0, "service":Landroid/webkit/IWebViewUpdateService;
    if-nez v0, :cond_1e

    .line 45
    new-array v1, v1, [Landroid/webkit/WebViewProviderInfo;

    return-object v1

    .line 48
    :cond_1e
    :try_start_1e
    invoke-interface {v0}, Landroid/webkit/IWebViewUpdateService;->getAllWebViewPackages()[Landroid/webkit/WebViewProviderInfo;

    move-result-object v1
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_22} :catch_23

    return-object v1

    .line 49
    :catch_23
    move-exception v1

    .line 50
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public static whitelist getCurrentWebViewPackageName()Ljava/lang/String;
    .registers 3

    .line 82
    invoke-static {}, Landroid/webkit/Flags;->updateServiceIpcWrapper()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 83
    invoke-static {}, Landroid/webkit/WebViewUpdateManager;->getInstance()Landroid/webkit/WebViewUpdateManager;

    move-result-object v0

    .line 84
    .local v0, "manager":Landroid/webkit/WebViewUpdateManager;
    if-nez v0, :cond_e

    .line 85
    return-object v1

    .line 87
    :cond_e
    invoke-virtual {v0}, Landroid/webkit/WebViewUpdateManager;->getCurrentWebViewPackageName()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 89
    .end local v0    # "manager":Landroid/webkit/WebViewUpdateManager;
    :cond_13
    invoke-static {}, Landroid/webkit/WebViewUpdateService;->getUpdateService()Landroid/webkit/IWebViewUpdateService;

    move-result-object v0

    .line 90
    .local v0, "service":Landroid/webkit/IWebViewUpdateService;
    if-nez v0, :cond_1a

    .line 91
    return-object v1

    .line 94
    :cond_1a
    :try_start_1a
    invoke-interface {v0}, Landroid/webkit/IWebViewUpdateService;->getCurrentWebViewPackageName()Ljava/lang/String;

    move-result-object v1
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1e} :catch_1f

    return-object v1

    .line 95
    :catch_1f
    move-exception v1

    .line 96
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method private static greylist-max-o getUpdateService()Landroid/webkit/IWebViewUpdateService;
    .registers 1

    .line 102
    invoke-static {}, Landroid/webkit/WebViewFactory;->getUpdateService()Landroid/webkit/IWebViewUpdateService;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist getValidWebViewPackages()[Landroid/webkit/WebViewProviderInfo;
    .registers 3

    .line 59
    invoke-static {}, Landroid/webkit/Flags;->updateServiceIpcWrapper()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 60
    invoke-static {}, Landroid/webkit/WebViewUpdateManager;->getInstance()Landroid/webkit/WebViewUpdateManager;

    move-result-object v0

    .line 61
    .local v0, "manager":Landroid/webkit/WebViewUpdateManager;
    if-nez v0, :cond_10

    .line 62
    new-array v1, v1, [Landroid/webkit/WebViewProviderInfo;

    return-object v1

    .line 64
    :cond_10
    invoke-virtual {v0}, Landroid/webkit/WebViewUpdateManager;->getValidWebViewPackages()[Landroid/webkit/WebViewProviderInfo;

    move-result-object v1

    return-object v1

    .line 66
    .end local v0    # "manager":Landroid/webkit/WebViewUpdateManager;
    :cond_15
    invoke-static {}, Landroid/webkit/WebViewUpdateService;->getUpdateService()Landroid/webkit/IWebViewUpdateService;

    move-result-object v0

    .line 67
    .local v0, "service":Landroid/webkit/IWebViewUpdateService;
    if-nez v0, :cond_1e

    .line 68
    new-array v1, v1, [Landroid/webkit/WebViewProviderInfo;

    return-object v1

    .line 71
    :cond_1e
    :try_start_1e
    invoke-interface {v0}, Landroid/webkit/IWebViewUpdateService;->getValidWebViewPackages()[Landroid/webkit/WebViewProviderInfo;

    move-result-object v1
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_22} :catch_23

    return-object v1

    .line 72
    :catch_23
    move-exception v1

    .line 73
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method
