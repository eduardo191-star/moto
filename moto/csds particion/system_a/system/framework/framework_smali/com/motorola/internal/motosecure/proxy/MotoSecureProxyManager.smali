.class public final Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;
.super Ljava/lang/Object;
.source "MotoSecureProxyManager.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mService:Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 27
    const-class v0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->mContext:Landroid/content/Context;

    .line 34
    iput-object p2, p0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->mService:Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    .line 35
    return-void
.end method


# virtual methods
.method public blacklist enableBlocklistWithUnsecureNetIfName(ZLjava/lang/String;)V
    .registers 5
    .param p1, "enabled"    # Z
    .param p2, "ifName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 95
    :try_start_0
    iget-object v0, p0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->mService:Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    invoke-interface {v0, p1, p2}, Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;->enableBlocklistWithUnsecureNetIfName(ZLjava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 98
    nop

    .line 99
    return-void

    .line 96
    :catch_7
    move-exception v0

    .line 97
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getBooleanResource(I)Z
    .registers 4
    .param p1, "internalId"    # I

    .line 63
    :try_start_0
    iget-object v0, p0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->mService:Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    invoke-interface {v0, p1}, Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;->getBooleanResource(I)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 64
    :catch_7
    move-exception v0

    .line 65
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getFormattedStringResource(ILjava/util/List;)Ljava/lang/String;
    .registers 5
    .param p1, "internalId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 55
    .local p2, "args":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_0
    iget-object v0, p0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->mService:Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    invoke-interface {v0, p1, p2}, Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;->getFormattedStringResource(ILjava/util/List;)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 56
    :catch_7
    move-exception v0

    .line 57
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getReadyForDisplayCount()I
    .registers 3

    .line 39
    :try_start_0
    iget-object v0, p0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->mService:Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    invoke-interface {v0}, Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;->getReadyForDisplayCount()I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 40
    :catch_7
    move-exception v0

    .line 41
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getStringResource(I)Ljava/lang/String;
    .registers 4
    .param p1, "internalId"    # I

    .line 47
    :try_start_0
    iget-object v0, p0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->mService:Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    invoke-interface {v0, p1}, Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;->getStringResource(I)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 48
    :catch_7
    move-exception v0

    .line 49
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setUidBlockedOnUnsecureNet(ZI)V
    .registers 5
    .param p1, "blocked"    # Z
    .param p2, "uid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 87
    :try_start_0
    iget-object v0, p0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->mService:Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    invoke-interface {v0, p1, p2}, Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;->setUidBlockedOnUnsecureNet(ZI)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 90
    nop

    .line 91
    return-void

    .line 88
    :catch_7
    move-exception v0

    .line 89
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist translateDrawableResourceId(I)I
    .registers 4
    .param p1, "internalId"    # I

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->mService:Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    invoke-interface {v0, p1}, Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;->translateDrawableResourceId(I)I

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 72
    :catch_7
    move-exception v0

    .line 73
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist updateLabelAndIcon(Landroid/content/ComponentName;Ljava/lang/String;I)V
    .registers 6
    .param p1, "component"    # Landroid/content/ComponentName;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "iconResourceId"    # I

    .line 79
    :try_start_0
    iget-object v0, p0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->mService:Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    invoke-interface {v0, p1, p2, p3}, Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;->updateLabelAndIcon(Landroid/content/ComponentName;Ljava/lang/String;I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 82
    nop

    .line 83
    return-void

    .line 80
    :catch_7
    move-exception v0

    .line 81
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method
