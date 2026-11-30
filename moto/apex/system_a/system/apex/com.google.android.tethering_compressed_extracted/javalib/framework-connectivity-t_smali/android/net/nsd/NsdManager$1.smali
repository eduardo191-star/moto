.class Landroid/net/nsd/NsdManager$1;
.super Ljava/lang/Object;
.source "NsdManager.java"

# interfaces
.implements Landroid/net/nsd/OffloadSession;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/nsd/NsdManager;->registerOffloadSession(Ljava/lang/String;JJLjava/util/concurrent/Executor;Landroid/net/nsd/OffloadEngine;)Landroid/net/nsd/OffloadSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/net/nsd/NsdManager;

.field final synthetic blacklist val$engine:Landroid/net/nsd/OffloadEngine;

.field final synthetic blacklist val$ifaceName:Ljava/lang/String;


# direct methods
.method constructor blacklist <init>(Landroid/net/nsd/NsdManager;Landroid/net/nsd/OffloadEngine;Ljava/lang/String;)V
    .registers 4
    .param p1, "this$0"    # Landroid/net/nsd/NsdManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 508
    iput-object p1, p0, Landroid/net/nsd/NsdManager$1;->this$0:Landroid/net/nsd/NsdManager;

    iput-object p2, p0, Landroid/net/nsd/NsdManager$1;->val$engine:Landroid/net/nsd/OffloadEngine;

    iput-object p3, p0, Landroid/net/nsd/NsdManager$1;->val$ifaceName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist handleOffloadedServiceInfoResponse(Landroid/net/nsd/NsdServiceInfo;Z)V
    .registers 5
    .param p1, "nsdServiceInfo"    # Landroid/net/nsd/NsdServiceInfo;
    .param p2, "isServiceLost"    # Z

    .line 544
    :try_start_0
    iget-object v0, p0, Landroid/net/nsd/NsdManager$1;->this$0:Landroid/net/nsd/NsdManager;

    iget-object v1, p0, Landroid/net/nsd/NsdManager$1;->val$engine:Landroid/net/nsd/OffloadEngine;

    invoke-static {v0, v1}, Landroid/net/nsd/NsdManager;->-$$Nest$misOffloadEngineRegistered(Landroid/net/nsd/NsdManager;Landroid/net/nsd/OffloadEngine;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 545
    iget-object v0, p0, Landroid/net/nsd/NsdManager$1;->this$0:Landroid/net/nsd/NsdManager;

    invoke-static {v0}, Landroid/net/nsd/NsdManager;->-$$Nest$fgetmService(Landroid/net/nsd/NsdManager;)Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    move-result-object v0

    iget-object v1, p0, Landroid/net/nsd/NsdManager$1;->val$ifaceName:Ljava/lang/String;

    invoke-interface {v0, p1, p2, v1}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->injectOffloadEngineResponse(Landroid/net/nsd/NsdServiceInfo;ZLjava/lang/String;)V

    .line 555
    goto :goto_22

    .line 551
    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This engine is not registered"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/nsd/NsdManager$1;
    .end local p1    # "nsdServiceInfo":Landroid/net/nsd/NsdServiceInfo;
    .end local p2    # "isServiceLost":Z
    throw v0
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1e} :catch_1e

    .line 553
    .restart local p0    # "this":Landroid/net/nsd/NsdManager$1;
    .restart local p1    # "nsdServiceInfo":Landroid/net/nsd/NsdServiceInfo;
    .restart local p2    # "isServiceLost":Z
    :catch_1e
    move-exception v0

    .line 554
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 556
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_22
    return-void
.end method


# virtual methods
.method public blacklist onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 5
    .param p1, "nsdServiceInfo"    # Landroid/net/nsd/NsdServiceInfo;

    .line 515
    new-instance v0, Landroid/net/nsd/NsdServiceInfo;

    .line 516
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v1

    .line 517
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/net/nsd/NsdServiceInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 519
    .local v0, "serviceFoundServiceInfo":Landroid/net/nsd/NsdServiceInfo;
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getSubtypes()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/nsd/NsdServiceInfo;->setSubtypes(Ljava/util/Set;)V

    .line 520
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Landroid/net/nsd/NsdManager$1;->handleOffloadedServiceInfoResponse(Landroid/net/nsd/NsdServiceInfo;Z)V

    .line 521
    return-void
.end method

.method public blacklist onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 3
    .param p1, "nsdServiceInfo"    # Landroid/net/nsd/NsdServiceInfo;

    .line 536
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/net/nsd/NsdManager$1;->handleOffloadedServiceInfoResponse(Landroid/net/nsd/NsdServiceInfo;Z)V

    .line 537
    return-void
.end method

.method public blacklist onServiceUpdated(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 3
    .param p1, "nsdServiceInfo"    # Landroid/net/nsd/NsdServiceInfo;

    .line 528
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/nsd/NsdManager$1;->handleOffloadedServiceInfoResponse(Landroid/net/nsd/NsdServiceInfo;Z)V

    .line 529
    return-void
.end method
