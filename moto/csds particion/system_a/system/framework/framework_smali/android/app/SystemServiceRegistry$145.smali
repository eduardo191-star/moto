.class Landroid/app/SystemServiceRegistry$145;
.super Landroid/app/SystemServiceRegistry$StaticServiceFetcher;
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
        "Landroid/app/SystemServiceRegistry$StaticServiceFetcher<",
        "Lcom/payjoy/service/MotoPayJoyDynamicManager;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 1778
    invoke-direct {p0}, Landroid/app/SystemServiceRegistry$StaticServiceFetcher;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createService()Lcom/payjoy/service/MotoPayJoyDynamicManager;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceManager$ServiceNotFoundException;
        }
    .end annotation

    .line 1781
    const-string/jumbo v0, "moto_payjoy_dynamic"

    invoke-static {v0}, Landroid/os/ServiceManager;->getServiceOrThrow(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1782
    .local v0, "b":Landroid/os/IBinder;
    invoke-static {v0}, Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub;->asInterface(Landroid/os/IBinder;)Lcom/payjoy/service/IMotoPayJoyDynamicManager;

    move-result-object v1

    .line 1783
    .local v1, "payJoyDynamicService":Lcom/payjoy/service/IMotoPayJoyDynamicManager;
    if-eqz v1, :cond_13

    .line 1784
    new-instance v2, Lcom/payjoy/service/MotoPayJoyDynamicManager;

    invoke-direct {v2, v1}, Lcom/payjoy/service/MotoPayJoyDynamicManager;-><init>(Lcom/payjoy/service/IMotoPayJoyDynamicManager;)V

    return-object v2

    .line 1787
    :cond_13
    const/4 v2, 0x0

    return-object v2
.end method

.method public bridge synthetic blacklist createService()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/ServiceManager$ServiceNotFoundException;
        }
    .end annotation

    .line 1778
    invoke-virtual {p0}, Landroid/app/SystemServiceRegistry$145;->createService()Lcom/payjoy/service/MotoPayJoyDynamicManager;

    move-result-object v0

    return-object v0
.end method
