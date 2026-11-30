.class public final synthetic Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

.field public synthetic f$1:Ljava/util/concurrent/Executor;


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/Executor;

    .line 4
    .line 5
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda0;

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda0;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, v1, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

    .line 12
    .line 13
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 14
    .line 15
    .line 16
    invoke-interface {p0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method
