.class Landroid/app/SystemServiceRegistry$140;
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
        "Landroid/app/ondeviceintelligence/OnDeviceIntelligenceManager;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 1720
    invoke-direct {p0}, Landroid/app/SystemServiceRegistry$CachedServiceFetcher;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createService(Landroid/app/ContextImpl;)Landroid/app/ondeviceintelligence/OnDeviceIntelligenceManager;
    .registers 6
    .param p1, "ctx"    # Landroid/app/ContextImpl;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceManager$ServiceNotFoundException;
        }
    .end annotation

    .line 1724
    const-string/jumbo v0, "on_device_intelligence"

    invoke-static {v0}, Landroid/os/ServiceManager;->getServiceOrThrow(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1726
    .local v0, "iBinder":Landroid/os/IBinder;
    nop

    .line 1727
    invoke-static {v0}, Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager;

    move-result-object v1

    .line 1728
    .local v1, "manager":Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager;
    new-instance v2, Landroid/app/ondeviceintelligence/OnDeviceIntelligenceManager;

    invoke-virtual {p1}, Landroid/app/ContextImpl;->getOuterContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Landroid/app/ondeviceintelligence/OnDeviceIntelligenceManager;-><init>(Landroid/content/Context;Landroid/app/ondeviceintelligence/IOnDeviceIntelligenceManager;)V

    return-object v2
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

    .line 1720
    invoke-virtual {p0, p1}, Landroid/app/SystemServiceRegistry$140;->createService(Landroid/app/ContextImpl;)Landroid/app/ondeviceintelligence/OnDeviceIntelligenceManager;

    move-result-object p1

    return-object p1
.end method
