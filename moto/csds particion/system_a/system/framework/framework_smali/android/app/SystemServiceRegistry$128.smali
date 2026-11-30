.class Landroid/app/SystemServiceRegistry$128;
.super Landroid/app/SystemServiceRegistry$CachedServiceFetcher;
.source "SystemServiceRegistry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/SystemServiceRegistry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/app/SystemServiceRegistry$CachedServiceFetcher<",
        "Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 1602
    invoke-direct {p0}, Landroid/app/SystemServiceRegistry$CachedServiceFetcher;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createService(Landroid/app/ContextImpl;)Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;
    .registers 5
    .param p1, "ctx"    # Landroid/app/ContextImpl;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceManager$ServiceNotFoundException;
        }
    .end annotation

    .line 1605
    nop

    .line 1606
    const-string/jumbo v0, "mot_secure_proxy"

    invoke-static {v0}, Landroid/os/ServiceManager;->getServiceOrThrow(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1605
    invoke-static {v0}, Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager$Stub;->asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;

    move-result-object v0

    .line 1607
    .local v0, "service":Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;
    new-instance v1, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    invoke-virtual {p1}, Landroid/app/ContextImpl;->getOuterContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;-><init>(Landroid/content/Context;Lcom/motorola/internal/motosecure/proxy/IMotoSecureProxyManager;)V

    return-object v1
.end method

.method public bridge synthetic blacklist createService(Landroid/app/ContextImpl;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceManager$ServiceNotFoundException;
        }
    .end annotation

    .line 1602
    invoke-virtual {p0, p1}, Landroid/app/SystemServiceRegistry$128;->createService(Landroid/app/ContextImpl;)Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object p1

    return-object p1
.end method
