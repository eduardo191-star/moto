.class public abstract Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;
.super Ljava/lang/Object;
.source "AbstractDiscoveryProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;,
        Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;
    }
.end annotation


# instance fields
.field protected final mContext:Landroid/content/Context;

.field protected final mController:Lcom/android/server/nearby/provider/DiscoveryProviderController;

.field protected final mExecutor:Ljava/util/concurrent/Executor;

.field protected mListener:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;


# direct methods
.method protected constructor <init>(Landroid/content/Context;Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mContext:Landroid/content/Context;

    .line 47
    iput-object p2, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mExecutor:Ljava/util/concurrent/Executor;

    .line 48
    new-instance p1, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;-><init>(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;Lcom/android/server/nearby/provider/AbstractDiscoveryProvider-IA;)V

    iput-object p1, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mController:Lcom/android/server/nearby/provider/DiscoveryProviderController;

    return-void
.end method


# virtual methods
.method public getController()Lcom/android/server/nearby/provider/DiscoveryProviderController;
    .registers 1

    .line 83
    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mController:Lcom/android/server/nearby/provider/DiscoveryProviderController;

    return-object p0
.end method

.method protected invalidateScanMode()V
    .registers 1

    .line 0
    return-void
.end method

.method protected abstract onSetScanFilters(Ljava/util/List;)V
.end method

.method protected abstract onStart()V
.end method

.method protected abstract onStop()V
.end method
