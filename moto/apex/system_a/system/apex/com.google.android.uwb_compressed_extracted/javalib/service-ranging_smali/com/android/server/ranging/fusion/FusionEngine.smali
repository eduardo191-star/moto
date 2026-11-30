.class public abstract Lcom/android/server/ranging/fusion/FusionEngine;
.super Ljava/lang/Object;
.source "FusionEngine.java"


# instance fields
.field protected mCallback:Lcom/android/server/ranging/fusion/FusionEngine$Callback;

.field protected final mFuser:Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;


# direct methods
.method protected constructor <init>(Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;)V
    .registers 2

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/android/server/ranging/fusion/FusionEngine;->mFuser:Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;

    const/4 p1, 0x0

    .line 72
    iput-object p1, p0, Lcom/android/server/ranging/fusion/FusionEngine;->mCallback:Lcom/android/server/ranging/fusion/FusionEngine$Callback;

    return-void
.end method


# virtual methods
.method public abstract addDataSource(Lcom/android/server/ranging/RangingTechnology;)V
.end method

.method public feed(Landroid/ranging/RangingData;)V
    .registers 4

    .line 96
    iget-object v0, p0, Lcom/android/server/ranging/fusion/FusionEngine;->mCallback:Lcom/android/server/ranging/fusion/FusionEngine$Callback;

    if-eqz v0, :cond_1b

    .line 97
    iget-object v0, p0, Lcom/android/server/ranging/fusion/FusionEngine;->mFuser:Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;

    invoke-virtual {p0}, Lcom/android/server/ranging/fusion/FusionEngine;->getDataSources()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;->fuse(Landroid/ranging/RangingData;Ljava/util/Set;)Ljava/util/Optional;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/ranging/fusion/FusionEngine;->mCallback:Lcom/android/server/ranging/fusion/FusionEngine$Callback;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/server/ranging/fusion/FusionEngine$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/fusion/FusionEngine$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/fusion/FusionEngine$Callback;)V

    invoke-virtual {p1, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_1b
    return-void
.end method

.method protected abstract getDataSources()Ljava/util/Set;
.end method

.method public abstract removeDataSource(Lcom/android/server/ranging/RangingTechnology;)V
.end method

.method public start(Lcom/android/server/ranging/fusion/FusionEngine$Callback;)V
    .registers 2

    .line 81
    iput-object p1, p0, Lcom/android/server/ranging/fusion/FusionEngine;->mCallback:Lcom/android/server/ranging/fusion/FusionEngine$Callback;

    return-void
.end method

.method public stop()V
    .registers 1

    .line 0
    return-void
.end method
