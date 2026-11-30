.class public final synthetic Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_16

    .line 6
    .line 7
    .line 8
    invoke-static {p0}, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->$r8$lambda$gmJ23NNiFs3vrLkctmAXXoQF0Uo(Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;)V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :pswitch_b
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 13
    .line 14
    monitor-enter v0

    .line 15
    const/4 v1, 0x1

    .line 16
    :try_start_f
    iput-boolean v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mEnabledLocked:Z

    .line 17
    .line 18
    monitor-exit v0

    .line 19
    return-void

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_13

    .line 22
    throw p0

    .line 23
    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_b
    .end packed-switch
.end method
