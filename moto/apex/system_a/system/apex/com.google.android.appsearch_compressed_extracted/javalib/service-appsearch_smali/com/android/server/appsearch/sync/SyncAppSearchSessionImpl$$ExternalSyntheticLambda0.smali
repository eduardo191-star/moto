.class public final synthetic Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

.field public synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_3c

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Landroid/app/appsearch/PutDocumentsRequest;

    .line 11
    .line 12
    check-cast p1, Landroid/app/appsearch/BatchResultCallback;

    .line 13
    .line 14
    iget-object v1, v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->mSession:Landroid/app/appsearch/AppSearchSession;

    .line 15
    .line 16
    iget-object v0, v0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mExecutor:Ljava/util/concurrent/Executor;

    .line 17
    .line 18
    invoke-virtual {v1, p0, v0, p1}, Landroid/app/appsearch/AppSearchSession;->put(Landroid/app/appsearch/PutDocumentsRequest;Ljava/util/concurrent/Executor;Landroid/app/appsearch/BatchResultCallback;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_15
    iget-object v0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 23
    .line 24
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p0, Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 27
    .line 28
    check-cast p1, Landroid/app/appsearch/BatchResultCallback;

    .line 29
    .line 30
    iget-object v1, v0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mSessionLock:Ljava/lang/Object;

    .line 31
    .line 32
    monitor-enter v1

    .line 33
    :try_start_20
    iget-object v2, v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->mSession:Landroid/app/appsearch/AppSearchSession;

    .line 34
    .line 35
    iget-object v0, v0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mExecutor:Ljava/util/concurrent/Executor;

    .line 36
    .line 37
    invoke-virtual {v2, p0, v0, p1}, Landroid/app/appsearch/AppSearchSession;->remove(Landroid/app/appsearch/RemoveByDocumentIdRequest;Ljava/util/concurrent/Executor;Landroid/app/appsearch/BatchResultCallback;)V

    .line 38
    .line 39
    .line 40
    monitor-exit v1

    .line 41
    return-void

    .line 42
    :catchall_29
    move-exception p0

    .line 43
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_20 .. :try_end_2b} :catchall_29

    .line 44
    throw p0

    .line 45
    :pswitch_2c
    iget-object v0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 46
    .line 47
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast p0, Landroid/app/appsearch/SetSchemaRequest;

    .line 50
    .line 51
    check-cast p1, Ljava/util/function/Consumer;

    .line 52
    .line 53
    iget-object v1, v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->mSession:Landroid/app/appsearch/AppSearchSession;

    .line 54
    .line 55
    iget-object v0, v0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mExecutor:Ljava/util/concurrent/Executor;

    .line 56
    .line 57
    invoke-virtual {v1, p0, v0, v0, p1}, Landroid/app/appsearch/AppSearchSession;->setSchema(Landroid/app/appsearch/SetSchemaRequest;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 58
    .line 59
    .line 60
    return-void

    .line 61
    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_15
    .end packed-switch
.end method
