.class public Lcom/android/server/backup/transport/TransportStatusCallback;
.super Lcom/android/internal/backup/ITransportStatusCallback$Stub;
.source "TransportStatusCallback.java"


# static fields
.field private static final OPERATION_STATUS_DEFAULT:I = 0x0

.field private static final TAG:Ljava/lang/String; = "TransportStatusCallback"


# instance fields
.field private mHasCompletedOperation:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

.field private mOperationStatus:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

.field private final mOperationTimeout:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 39
    invoke-direct {p0}, Lcom/android/internal/backup/ITransportStatusCallback$Stub;-><init>()V

    .line 34
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mOperationStatus:I

    .line 36
    iput-boolean v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mHasCompletedOperation:Z

    .line 40
    invoke-static {}, Lcom/android/server/backup/BackupAndRestoreFeatureFlags;->getBackupTransportCallbackTimeoutMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mOperationTimeout:J

    .line 41
    return-void
.end method

.method constructor <init>(I)V
    .registers 4
    .param p1, "operationTimeout"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 44
    invoke-direct {p0}, Lcom/android/internal/backup/ITransportStatusCallback$Stub;-><init>()V

    .line 34
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mOperationStatus:I

    .line 36
    iput-boolean v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mHasCompletedOperation:Z

    .line 45
    int-to-long v0, p1

    iput-wide v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mOperationTimeout:J

    .line 46
    return-void
.end method


# virtual methods
.method declared-synchronized getOperationStatus()I
    .registers 7

    monitor-enter p0

    .line 62
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mHasCompletedOperation:Z

    if-eqz v0, :cond_b

    .line 63
    iget v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mOperationStatus:I
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return v0

    .line 61
    .end local p0    # "this":Lcom/android/server/backup/transport/TransportStatusCallback;
    :catchall_9
    move-exception v0

    goto :goto_43

    .line 66
    :cond_b
    :try_start_b
    iget-wide v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mOperationTimeout:J
    :try_end_d
    .catchall {:try_start_b .. :try_end_d} :catchall_9

    .line 68
    .local v0, "timeoutLeft":J
    :goto_d
    :try_start_d
    iget-boolean v2, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mHasCompletedOperation:Z

    if-nez v2, :cond_2f

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_2f

    .line 69
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 70
    .local v2, "waitStartTime":J
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 71
    iget-boolean v4, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mHasCompletedOperation:Z

    if-eqz v4, :cond_28

    .line 72
    iget v4, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mOperationStatus:I
    :try_end_24
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_24} :catch_26
    .catchall {:try_start_d .. :try_end_24} :catchall_9

    monitor-exit p0

    return v4

    .line 78
    .end local v2    # "waitStartTime":J
    :catch_26
    move-exception v2

    goto :goto_37

    .line 74
    .restart local v2    # "waitStartTime":J
    :cond_28
    :try_start_28
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    sub-long/2addr v0, v4

    .line 75
    .end local v2    # "waitStartTime":J
    goto :goto_d

    .line 77
    :cond_2f
    const-string v2, "TransportStatusCallback"

    const-string v3, "Couldn\'t get operation status from transport"

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36
    .catch Ljava/lang/InterruptedException; {:try_start_28 .. :try_end_36} :catch_26
    .catchall {:try_start_28 .. :try_end_36} :catchall_9

    .line 80
    goto :goto_3f

    .line 78
    :goto_37
    nop

    .line 79
    .local v2, "e":Ljava/lang/InterruptedException;
    :try_start_38
    const-string v3, "TransportStatusCallback"

    const-string v4, "Couldn\'t get operation status from transport: "

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3f
    .catchall {:try_start_38 .. :try_end_3f} :catchall_9

    .line 82
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_3f
    monitor-exit p0

    const/16 v2, -0x3e8

    return v2

    .line 61
    .end local v0    # "timeoutLeft":J
    :goto_43
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized onOperationComplete()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 58
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0, v0}, Lcom/android/server/backup/transport/TransportStatusCallback;->onOperationCompleteWithStatus(I)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_7

    .line 59
    monitor-exit p0

    return-void

    .line 57
    .end local p0    # "this":Lcom/android/server/backup/transport/TransportStatusCallback;
    :catchall_7
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized onOperationCompleteWithStatus(I)V
    .registers 3
    .param p1, "status"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 50
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mHasCompletedOperation:Z

    .line 51
    iput p1, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mOperationStatus:I

    .line 53
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_9
    .catchall {:try_start_2 .. :try_end_9} :catchall_b

    .line 54
    monitor-exit p0

    return-void

    .line 49
    .end local p0    # "this":Lcom/android/server/backup/transport/TransportStatusCallback;
    .end local p1    # "status":I
    :catchall_b
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized reset()V
    .registers 2

    monitor-enter p0

    .line 86
    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mHasCompletedOperation:Z

    .line 87
    iput v0, p0, Lcom/android/server/backup/transport/TransportStatusCallback;->mOperationStatus:I
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_8

    .line 88
    monitor-exit p0

    return-void

    .line 85
    .end local p0    # "this":Lcom/android/server/backup/transport/TransportStatusCallback;
    :catchall_8
    move-exception v0

    monitor-exit p0

    throw v0
.end method
