.class Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;
.super Ljava/lang/Object;
.source "AbstractDiscoveryProvider.java"

# interfaces
.implements Lcom/android/server/nearby/provider/DiscoveryProviderController;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Controller"
.end annotation


# instance fields
.field private mScanMode:I

.field private mStarted:Z

.field final synthetic this$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;


# direct methods
.method public static synthetic $r8$lambda$bn_-qOEN5DEGZEK-ZmB3ATFvG28(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->lambda$setProviderScanFilters$0(Ljava/util/List;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;)V
    .registers 2

    .line 99
    iput-object p1, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->this$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 101
    iput-boolean p1, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->mStarted:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;Lcom/android/server/nearby/provider/AbstractDiscoveryProvider-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;-><init>(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;)V

    return-void
.end method

.method private synthetic lambda$setProviderScanFilters$0(Ljava/util/List;)V
    .registers 2

    .line 152
    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->this$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->onSetScanFilters(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public getProviderScanMode()I
    .registers 1

    .line 137
    iget p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->mScanMode:I

    return p0
.end method

.method public isStarted()Z
    .registers 1

    .line 111
    iget-boolean p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->mStarted:Z

    return p0
.end method

.method public setListener(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;)V
    .registers 2

    .line 106
    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->this$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;

    iput-object p1, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mListener:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;

    return-void
.end method

.method public setProviderScanFilters(Ljava/util/List;)V
    .registers 4

    .line 152
    iget-object v0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->this$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;

    iget-object v0, v0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;Ljava/util/List;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setProviderScanMode(I)V
    .registers 3

    .line 142
    iget v0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->mScanMode:I

    if-ne v0, p1, :cond_c

    .line 143
    const-string p0, "NearbyService"

    const-string p1, "Provider already in desired scan mode."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 146
    :cond_c
    iput p1, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->mScanMode:I

    .line 147
    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->this$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;

    iget-object p1, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public start()V
    .registers 3

    .line 116
    iget-boolean v0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->mStarted:Z

    if-eqz v0, :cond_c

    .line 117
    const-string p0, "NearbyService"

    const-string v0, "Provider already started."

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    const/4 v0, 0x1

    .line 120
    iput-boolean v0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->mStarted:Z

    .line 121
    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->this$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;

    iget-object v0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public stop()V
    .registers 3

    .line 126
    iget-boolean v0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->mStarted:Z

    if-nez v0, :cond_c

    .line 127
    const-string p0, "NearbyService"

    const-string v0, "Provider already stopped."

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    const/4 v0, 0x0

    .line 130
    iput-boolean v0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->mStarted:Z

    .line 131
    iget-object p0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller;->this$0:Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;

    iget-object v0, p0, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Controller$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
