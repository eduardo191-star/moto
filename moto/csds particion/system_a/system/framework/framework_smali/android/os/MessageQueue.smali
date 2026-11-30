.class public final Landroid/os/MessageQueue;
.super Ljava/lang/Object;
.source "MessageQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/MessageQueue$OnFileDescriptorEventListener;,
        Landroid/os/MessageQueue$FileDescriptorRecord;,
        Landroid/os/MessageQueue$IdleHandler;
    }
.end annotation


# static fields
.field private static final greylist-max-o DEBUG:Z = false

.field private static final greylist-max-o TAG:Ljava/lang/String; = "MessageQueue"


# instance fields
.field private blacklist mAsyncMessageCount:I

.field private greylist-max-o mBlocked:Z

.field private greylist-max-o mFileDescriptorRecords:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/os/MessageQueue$FileDescriptorRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final greylist mIdleHandlers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/os/MessageQueue$IdleHandler;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mLast:Landroid/os/Message;

.field greylist mMessages:Landroid/os/Message;

.field private greylist mNextBarrierToken:I

.field private greylist-max-o mPendingIdleHandlers:[Landroid/os/MessageQueue$IdleHandler;

.field private greylist mPtr:J

.field private final greylist mQuitAllowed:Z

.field private greylist-max-o mQuitting:Z


# direct methods
.method constructor greylist-max-o <init>(Z)V
    .registers 4
    .param p1, "quitAllowed"    # Z

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/os/MessageQueue;->mIdleHandlers:Ljava/util/ArrayList;

    .line 86
    iput-boolean p1, p0, Landroid/os/MessageQueue;->mQuitAllowed:Z

    .line 87
    invoke-static {}, Landroid/os/MessageQueue;->nativeInit()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MessageQueue;->mPtr:J

    .line 88
    return-void
.end method

.method private greylist-max-r dispatchEvents(II)I
    .registers 10
    .param p1, "fd"    # I
    .param p2, "events"    # I

    .line 287
    monitor-enter p0

    .line 288
    :try_start_1
    iget-object v0, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/MessageQueue$FileDescriptorRecord;

    .line 289
    .local v0, "record":Landroid/os/MessageQueue$FileDescriptorRecord;
    if-nez v0, :cond_e

    .line 290
    monitor-exit p0

    const/4 v1, 0x0

    return v1

    .line 293
    :cond_e
    iget v1, v0, Landroid/os/MessageQueue$FileDescriptorRecord;->mEvents:I

    .line 294
    .local v1, "oldWatchedEvents":I
    and-int/2addr p2, v1

    .line 295
    if-nez p2, :cond_15

    .line 296
    monitor-exit p0

    return v1

    .line 299
    :cond_15
    iget-object v2, v0, Landroid/os/MessageQueue$FileDescriptorRecord;->mListener:Landroid/os/MessageQueue$OnFileDescriptorEventListener;

    .line 300
    .local v2, "listener":Landroid/os/MessageQueue$OnFileDescriptorEventListener;
    iget v3, v0, Landroid/os/MessageQueue$FileDescriptorRecord;->mSeq:I

    .line 301
    .local v3, "seq":I
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_4a

    .line 304
    iget-object v4, v0, Landroid/os/MessageQueue$FileDescriptorRecord;->mDescriptor:Ljava/io/FileDescriptor;

    invoke-interface {v2, v4, p2}, Landroid/os/MessageQueue$OnFileDescriptorEventListener;->onFileDescriptorEvents(Ljava/io/FileDescriptor;I)I

    move-result v4

    .line 306
    .local v4, "newWatchedEvents":I
    if-eqz v4, :cond_24

    .line 307
    or-int/lit8 v4, v4, 0x4

    .line 312
    :cond_24
    if-eq v4, v1, :cond_49

    .line 313
    monitor-enter p0

    .line 314
    :try_start_27
    iget-object v5, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    invoke-virtual {v5, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v5

    .line 315
    .local v5, "index":I
    if-ltz v5, :cond_44

    iget-object v6, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_44

    iget v6, v0, Landroid/os/MessageQueue$FileDescriptorRecord;->mSeq:I

    if-ne v6, v3, :cond_44

    .line 317
    iput v4, v0, Landroid/os/MessageQueue$FileDescriptorRecord;->mEvents:I

    .line 318
    if-nez v4, :cond_44

    .line 319
    iget-object v6, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->removeAt(I)V

    .line 322
    .end local v5    # "index":I
    :cond_44
    monitor-exit p0

    goto :goto_49

    :catchall_46
    move-exception v5

    monitor-exit p0
    :try_end_48
    .catchall {:try_start_27 .. :try_end_48} :catchall_46

    throw v5

    .line 326
    :cond_49
    :goto_49
    return v4

    .line 301
    .end local v0    # "record":Landroid/os/MessageQueue$FileDescriptorRecord;
    .end local v1    # "oldWatchedEvents":I
    .end local v2    # "listener":Landroid/os/MessageQueue$OnFileDescriptorEventListener;
    .end local v3    # "seq":I
    .end local v4    # "newWatchedEvents":I
    :catchall_4a
    move-exception v0

    :try_start_4b
    monitor-exit p0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4a

    throw v0
.end method

.method private greylist-max-o dispose()V
    .registers 5

    .line 102
    iget-wide v0, p0, Landroid/os/MessageQueue;->mPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_f

    .line 103
    iget-wide v0, p0, Landroid/os/MessageQueue;->mPtr:J

    invoke-static {v0, v1}, Landroid/os/MessageQueue;->nativeDestroy(J)V

    .line 104
    iput-wide v2, p0, Landroid/os/MessageQueue;->mPtr:J

    .line 106
    :cond_f
    return-void
.end method

.method private greylist-max-o isPollingLocked()Z
    .registers 3

    .line 176
    iget-boolean v0, p0, Landroid/os/MessageQueue;->mQuitting:Z

    if-nez v0, :cond_e

    iget-wide v0, p0, Landroid/os/MessageQueue;->mPtr:J

    invoke-static {v0, v1}, Landroid/os/MessageQueue;->nativeIsPolling(J)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private static native greylist-max-o nativeDestroy(J)V
.end method

.method private static native greylist-max-o nativeInit()J
.end method

.method private static native greylist-max-o nativeIsPolling(J)Z
.end method

.method private native greylist nativePollOnce(JI)V
.end method

.method private static native greylist-max-o nativeSetFileDescriptorEvents(JII)V
.end method

.method private static native greylist-max-o nativeWake(J)V
.end method

.method private greylist-max-o postSyncBarrier(J)I
    .registers 9
    .param p1, "when"    # J

    .line 499
    monitor-enter p0

    .line 500
    :try_start_1
    iget v0, p0, Landroid/os/MessageQueue;->mNextBarrierToken:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Landroid/os/MessageQueue;->mNextBarrierToken:I

    .line 501
    .local v0, "token":I
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 502
    .local v1, "msg":Landroid/os/Message;
    invoke-virtual {v1}, Landroid/os/Message;->markInUse()V

    .line 503
    iput-wide p1, v1, Landroid/os/Message;->when:J

    .line 504
    iput v0, v1, Landroid/os/Message;->arg1:I

    .line 506
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->messageQueueTailTracking()Z

    move-result v2

    if-eqz v2, :cond_2f

    iget-object v2, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    if-eqz v2, :cond_2f

    iget-object v2, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    iget-wide v2, v2, Landroid/os/Message;->when:J

    cmp-long v2, v2, p1

    if-gtz v2, :cond_2f

    .line 508
    iget-object v2, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    iput-object v1, v2, Landroid/os/Message;->next:Landroid/os/Message;

    .line 509
    iput-object v1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 510
    const/4 v2, 0x0

    iput-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 511
    monitor-exit p0

    return v0

    .line 514
    :cond_2f
    const/4 v2, 0x0

    .line 515
    .local v2, "prev":Landroid/os/Message;
    iget-object v3, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 516
    .local v3, "p":Landroid/os/Message;
    const-wide/16 v4, 0x0

    cmp-long v4, p1, v4

    if-eqz v4, :cond_45

    .line 517
    :goto_38
    if-eqz v3, :cond_45

    iget-wide v4, v3, Landroid/os/Message;->when:J

    cmp-long v4, v4, p1

    if-gtz v4, :cond_45

    .line 518
    move-object v2, v3

    .line 519
    iget-object v4, v3, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v3, v4

    goto :goto_38

    .line 523
    :cond_45
    if-nez v3, :cond_49

    .line 525
    iput-object v1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 528
    :cond_49
    if-eqz v2, :cond_50

    .line 529
    iput-object v3, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 530
    iput-object v1, v2, Landroid/os/Message;->next:Landroid/os/Message;

    goto :goto_54

    .line 532
    :cond_50
    iput-object v3, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 533
    iput-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 535
    :goto_54
    monitor-exit p0

    return v0

    .line 536
    .end local v0    # "token":I
    .end local v1    # "msg":Landroid/os/Message;
    .end local v2    # "prev":Landroid/os/Message;
    .end local v3    # "p":Landroid/os/Message;
    :catchall_56
    move-exception v0

    monitor-exit p0
    :try_end_58
    .catchall {:try_start_1 .. :try_end_58} :catchall_56

    throw v0
.end method

.method private greylist-max-o removeAllFutureMessagesLocked()V
    .registers 7

    .line 1062
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1063
    .local v0, "now":J
    iget-object v2, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 1064
    .local v2, "p":Landroid/os/Message;
    if-eqz v2, :cond_3a

    .line 1065
    iget-wide v3, v2, Landroid/os/Message;->when:J

    cmp-long v3, v3, v0

    if-lez v3, :cond_12

    .line 1066
    invoke-direct {p0}, Landroid/os/MessageQueue;->removeAllMessagesLocked()V

    goto :goto_3a

    .line 1070
    :cond_12
    :goto_12
    iget-object v3, v2, Landroid/os/Message;->next:Landroid/os/Message;

    .line 1071
    .local v3, "n":Landroid/os/Message;
    if-nez v3, :cond_17

    .line 1072
    return-void

    .line 1074
    :cond_17
    iget-wide v4, v3, Landroid/os/Message;->when:J

    cmp-long v4, v4, v0

    if-lez v4, :cond_38

    .line 1075
    nop

    .line 1079
    const/4 v4, 0x0

    iput-object v4, v2, Landroid/os/Message;->next:Landroid/os/Message;

    .line 1080
    iput-object v2, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 1083
    :cond_23
    move-object v2, v3

    .line 1084
    iget-object v3, v2, Landroid/os/Message;->next:Landroid/os/Message;

    .line 1085
    invoke-virtual {v2}, Landroid/os/Message;->isAsynchronous()Z

    move-result v4

    if-eqz v4, :cond_32

    .line 1086
    iget v4, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 1088
    :cond_32
    invoke-virtual {v2}, Landroid/os/Message;->recycleUnchecked()V

    .line 1089
    if-nez v3, :cond_23

    goto :goto_3a

    .line 1077
    :cond_38
    move-object v2, v3

    goto :goto_12

    .line 1092
    .end local v3    # "n":Landroid/os/Message;
    :cond_3a
    :goto_3a
    return-void
.end method

.method private greylist-max-o removeAllMessagesLocked()V
    .registers 3

    .line 1050
    iget-object v0, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 1051
    .local v0, "p":Landroid/os/Message;
    :goto_2
    if-eqz v0, :cond_b

    .line 1052
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 1053
    .local v1, "n":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->recycleUnchecked()V

    .line 1054
    move-object v0, v1

    .line 1055
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_2

    .line 1056
    :cond_b
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 1057
    iput-object v1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 1058
    const/4 v1, 0x0

    iput v1, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 1059
    return-void
.end method

.method private greylist-max-o updateOnFileDescriptorEventListenerLocked(Ljava/io/FileDescriptor;ILandroid/os/MessageQueue$OnFileDescriptorEventListener;)V
    .registers 10
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "events"    # I
    .param p3, "listener"    # Landroid/os/MessageQueue$OnFileDescriptorEventListener;

    .line 244
    invoke-virtual {p1}, Ljava/io/FileDescriptor;->getInt$()I

    move-result v0

    .line 246
    .local v0, "fdNum":I
    const/4 v1, -0x1

    .line 247
    .local v1, "index":I
    const/4 v2, 0x0

    .line 248
    .local v2, "record":Landroid/os/MessageQueue$FileDescriptorRecord;
    iget-object v3, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    if-eqz v3, :cond_22

    .line 249
    iget-object v3, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v1

    .line 250
    if-ltz v1, :cond_22

    .line 251
    iget-object v3, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Landroid/os/MessageQueue$FileDescriptorRecord;

    .line 252
    if-eqz v2, :cond_22

    iget v3, v2, Landroid/os/MessageQueue$FileDescriptorRecord;->mEvents:I

    if-ne v3, p2, :cond_22

    .line 253
    return-void

    .line 258
    :cond_22
    if-eqz p2, :cond_4f

    .line 259
    or-int/lit8 p2, p2, 0x4

    .line 260
    if-nez v2, :cond_3f

    .line 261
    iget-object v3, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    if-nez v3, :cond_33

    .line 262
    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    iput-object v3, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    .line 264
    :cond_33
    new-instance v3, Landroid/os/MessageQueue$FileDescriptorRecord;

    invoke-direct {v3, p1, p2, p3}, Landroid/os/MessageQueue$FileDescriptorRecord;-><init>(Ljava/io/FileDescriptor;ILandroid/os/MessageQueue$OnFileDescriptorEventListener;)V

    move-object v2, v3

    .line 265
    iget-object v3, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_49

    .line 267
    :cond_3f
    iput-object p3, v2, Landroid/os/MessageQueue$FileDescriptorRecord;->mListener:Landroid/os/MessageQueue$OnFileDescriptorEventListener;

    .line 268
    iput p2, v2, Landroid/os/MessageQueue$FileDescriptorRecord;->mEvents:I

    .line 269
    iget v3, v2, Landroid/os/MessageQueue$FileDescriptorRecord;->mSeq:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Landroid/os/MessageQueue$FileDescriptorRecord;->mSeq:I

    .line 271
    :goto_49
    iget-wide v3, p0, Landroid/os/MessageQueue;->mPtr:J

    invoke-static {v3, v4, v0, p2}, Landroid/os/MessageQueue;->nativeSetFileDescriptorEvents(JII)V

    goto :goto_5e

    .line 272
    :cond_4f
    if-eqz v2, :cond_5e

    .line 273
    const/4 v3, 0x0

    iput v3, v2, Landroid/os/MessageQueue$FileDescriptorRecord;->mEvents:I

    .line 274
    iget-object v4, p0, Landroid/os/MessageQueue;->mFileDescriptorRecords:Landroid/util/SparseArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->removeAt(I)V

    .line 275
    iget-wide v4, p0, Landroid/os/MessageQueue;->mPtr:J

    invoke-static {v4, v5, v0, v3}, Landroid/os/MessageQueue;->nativeSetFileDescriptorEvents(JII)V

    .line 277
    :cond_5e
    :goto_5e
    return-void
.end method


# virtual methods
.method public whitelist addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V
    .registers 4
    .param p1, "handler"    # Landroid/os/MessageQueue$IdleHandler;

    .line 133
    if-eqz p1, :cond_d

    .line 136
    monitor-enter p0

    .line 137
    :try_start_3
    iget-object v0, p0, Landroid/os/MessageQueue;->mIdleHandlers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    monitor-exit p0

    .line 139
    return-void

    .line 138
    :catchall_a
    move-exception v0

    monitor-exit p0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v0

    .line 134
    :cond_d
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Can\'t add a null IdleHandler"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist addOnFileDescriptorEventListener(Ljava/io/FileDescriptor;ILandroid/os/MessageQueue$OnFileDescriptorEventListener;)V
    .registers 6
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "events"    # I
    .param p3, "listener"    # Landroid/os/MessageQueue$OnFileDescriptorEventListener;

    .line 206
    if-eqz p1, :cond_16

    .line 209
    if-eqz p3, :cond_d

    .line 213
    monitor-enter p0

    .line 214
    :try_start_5
    invoke-direct {p0, p1, p2, p3}, Landroid/os/MessageQueue;->updateOnFileDescriptorEventListenerLocked(Ljava/io/FileDescriptor;ILandroid/os/MessageQueue$OnFileDescriptorEventListener;)V

    .line 215
    monitor-exit p0

    .line 216
    return-void

    .line 215
    :catchall_a
    move-exception v0

    monitor-exit p0
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_a

    throw v0

    .line 210
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "listener must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 207
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "fd must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method greylist-max-o dump(Landroid/util/Printer;Ljava/lang/String;Landroid/os/Handler;)V
    .registers 10
    .param p1, "pw"    # Landroid/util/Printer;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "h"    # Landroid/os/Handler;

    .line 1095
    monitor-enter p0

    .line 1096
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1097
    .local v0, "now":J
    const/4 v2, 0x0

    .line 1098
    .local v2, "n":I
    iget-object v3, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .local v3, "msg":Landroid/os/Message;
    :goto_8
    if-eqz v3, :cond_3e

    .line 1099
    if-eqz p3, :cond_10

    iget-object v4, v3, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne p3, v4, :cond_38

    .line 1100
    :cond_10
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "Message "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3, v0, v1}, Landroid/os/Message;->toString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 1102
    :cond_38
    add-int/lit8 v2, v2, 0x1

    .line 1098
    iget-object v4, v3, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v3, v4

    goto :goto_8

    .line 1104
    .end local v3    # "msg":Landroid/os/Message;
    :cond_3e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "(Total messages: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", polling="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Landroid/os/MessageQueue;->isPollingLocked()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", quitting="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Landroid/os/MessageQueue;->mQuitting:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 1106
    .end local v0    # "now":J
    .end local v2    # "n":I
    monitor-exit p0

    .line 1107
    return-void

    .line 1106
    :catchall_7a
    move-exception v0

    monitor-exit p0
    :try_end_7c
    .catchall {:try_start_1 .. :try_end_7c} :catchall_7a

    throw v0
.end method

.method blacklist dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V
    .registers 9
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "fieldId"    # J

    .line 1110
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 1111
    .local v0, "messageQueueToken":J
    monitor-enter p0

    .line 1112
    :try_start_5
    iget-object v2, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .local v2, "msg":Landroid/os/Message;
    :goto_7
    if-eqz v2, :cond_15

    .line 1113
    const-wide v3, 0x20b00000001L

    invoke-virtual {v2, p1, v3, v4}, Landroid/os/Message;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 1112
    iget-object v3, v2, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v2, v3

    goto :goto_7

    .line 1115
    .end local v2    # "msg":Landroid/os/Message;
    :cond_15
    invoke-direct {p0}, Landroid/os/MessageQueue;->isPollingLocked()Z

    move-result v2

    const-wide v3, 0x10800000002L

    invoke-virtual {p1, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 1116
    iget-boolean v2, p0, Landroid/os/MessageQueue;->mQuitting:Z

    const-wide v3, 0x10800000003L

    invoke-virtual {p1, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 1117
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_5 .. :try_end_2c} :catchall_30

    .line 1118
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 1119
    return-void

    .line 1117
    :catchall_30
    move-exception v2

    :try_start_31
    monitor-exit p0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw v2
.end method

.method greylist-max-o enqueueMessage(Landroid/os/Message;J)Z
    .registers 12
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "when"    # J

    .line 590
    iget-object v0, p1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-eqz v0, :cond_fc

    .line 594
    monitor-enter p0

    .line 595
    :try_start_5
    invoke-virtual {p1}, Landroid/os/Message;->isInUse()Z

    move-result v0

    if-nez v0, :cond_e0

    .line 599
    iget-boolean v0, p0, Landroid/os/MessageQueue;->mQuitting:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_38

    .line 600
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Landroid/os/Message;->target:Landroid/os/Handler;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " sending message to a Handler on a dead thread"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 602
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v2, "MessageQueue"

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 603
    invoke-virtual {p1}, Landroid/os/Message;->recycle()V

    .line 604
    monitor-exit p0

    return v1

    .line 607
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :cond_38
    invoke-virtual {p1}, Landroid/os/Message;->markInUse()V

    .line 608
    iput-wide p2, p1, Landroid/os/Message;->when:J

    .line 609
    iget-object v0, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 611
    .local v0, "p":Landroid/os/Message;
    const/4 v2, 0x1

    if-eqz v0, :cond_c0

    const-wide/16 v3, 0x0

    cmp-long v3, p2, v3

    if-eqz v3, :cond_c0

    iget-wide v3, v0, Landroid/os/Message;->when:J

    cmp-long v3, p2, v3

    if-gez v3, :cond_50

    goto/16 :goto_c0

    .line 623
    :cond_50
    iget-boolean v3, p0, Landroid/os/MessageQueue;->mBlocked:Z

    if-eqz v3, :cond_60

    iget-object v3, v0, Landroid/os/Message;->target:Landroid/os/Handler;

    if-nez v3, :cond_60

    invoke-virtual {p1}, Landroid/os/Message;->isAsynchronous()Z

    move-result v3

    if-eqz v3, :cond_60

    move v3, v2

    goto :goto_61

    :cond_60
    move v3, v1

    .line 628
    .local v3, "needWake":Z
    :goto_61
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->messageQueueTailTracking()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_a1

    .line 629
    iget-object v4, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    iget-wide v6, v4, Landroid/os/Message;->when:J

    cmp-long v4, p2, v6

    if-ltz v4, :cond_80

    .line 630
    if-eqz v3, :cond_77

    iget v4, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    if-nez v4, :cond_77

    move v1, v2

    .line 631
    .end local v3    # "needWake":Z
    .local v1, "needWake":Z
    :cond_77
    iput-object v5, p1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 632
    iget-object v3, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    iput-object p1, v3, Landroid/os/Message;->next:Landroid/os/Message;

    .line 633
    iput-object p1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    goto :goto_cc

    .line 638
    .end local v1    # "needWake":Z
    .restart local v3    # "needWake":Z
    :cond_80
    :goto_80
    move-object v1, v0

    .line 639
    .local v1, "prev":Landroid/os/Message;
    iget-object v4, v0, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v0, v4

    .line 640
    if-eqz v0, :cond_97

    iget-wide v4, v0, Landroid/os/Message;->when:J

    cmp-long v4, p2, v4

    if-gez v4, :cond_8d

    .line 641
    goto :goto_97

    .line 643
    :cond_8d
    if-eqz v3, :cond_80

    invoke-virtual {v0}, Landroid/os/Message;->isAsynchronous()Z

    move-result v4

    if-eqz v4, :cond_80

    .line 644
    const/4 v3, 0x0

    goto :goto_80

    .line 647
    :cond_97
    :goto_97
    if-nez v0, :cond_9b

    .line 649
    iput-object p1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 651
    :cond_9b
    iput-object v0, p1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 652
    iput-object p1, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 653
    .end local v1    # "prev":Landroid/os/Message;
    move v1, v3

    goto :goto_cc

    .line 657
    :cond_a1
    :goto_a1
    move-object v1, v0

    .line 658
    .restart local v1    # "prev":Landroid/os/Message;
    iget-object v4, v0, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v0, v4

    .line 659
    if-eqz v0, :cond_b8

    iget-wide v6, v0, Landroid/os/Message;->when:J

    cmp-long v4, p2, v6

    if-gez v4, :cond_ae

    .line 660
    goto :goto_b8

    .line 662
    :cond_ae
    if-eqz v3, :cond_a1

    invoke-virtual {v0}, Landroid/os/Message;->isAsynchronous()Z

    move-result v4

    if-eqz v4, :cond_a1

    .line 663
    const/4 v3, 0x0

    goto :goto_a1

    .line 666
    :cond_b8
    :goto_b8
    iput-object v0, p1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 667
    iput-object p1, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 683
    iput-object v5, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    move v1, v3

    goto :goto_cc

    .line 613
    .end local v1    # "prev":Landroid/os/Message;
    .end local v3    # "needWake":Z
    :cond_c0
    :goto_c0
    iput-object v0, p1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 614
    iput-object p1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 615
    iget-boolean v1, p0, Landroid/os/MessageQueue;->mBlocked:Z

    .line 616
    .local v1, "needWake":Z
    if-nez v0, :cond_cc

    .line 617
    iget-object v3, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    iput-object v3, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 687
    :cond_cc
    :goto_cc
    invoke-virtual {p1}, Landroid/os/Message;->isAsynchronous()Z

    move-result v3

    if-eqz v3, :cond_d7

    .line 688
    iget v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/2addr v3, v2

    iput v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 692
    :cond_d7
    if-eqz v1, :cond_de

    .line 693
    iget-wide v3, p0, Landroid/os/MessageQueue;->mPtr:J

    invoke-static {v3, v4}, Landroid/os/MessageQueue;->nativeWake(J)V

    .line 695
    .end local v0    # "p":Landroid/os/Message;
    .end local v1    # "needWake":Z
    :cond_de
    monitor-exit p0

    .line 696
    return v2

    .line 596
    :cond_e0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " This message is already in use."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/os/MessageQueue;
    .end local p1    # "msg":Landroid/os/Message;
    .end local p2    # "when":J
    throw v0

    .line 695
    .restart local p0    # "this":Landroid/os/MessageQueue;
    .restart local p1    # "msg":Landroid/os/Message;
    .restart local p2    # "when":J
    :catchall_f9
    move-exception v0

    monitor-exit p0
    :try_end_fb
    .catchall {:try_start_5 .. :try_end_fb} :catchall_f9

    throw v0

    .line 591
    :cond_fc
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Message must have a target."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 93
    :try_start_0
    invoke-direct {p0}, Landroid/os/MessageQueue;->dispose()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_8

    .line 95
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 96
    nop

    .line 97
    return-void

    .line 95
    :catchall_8
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 96
    throw v0
.end method

.method blacklist hasEqualMessages(Landroid/os/Handler;ILjava/lang/Object;)Z
    .registers 7
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "object"    # Ljava/lang/Object;

    .line 717
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 718
    return v0

    .line 721
    :cond_4
    monitor-enter p0

    .line 722
    :try_start_5
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 723
    .local v1, "p":Landroid/os/Message;
    :goto_7
    if-eqz v1, :cond_22

    .line 724
    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v2, p1, :cond_1e

    iget v2, v1, Landroid/os/Message;->what:I

    if-ne v2, p2, :cond_1e

    if-eqz p3, :cond_1b

    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 725
    :cond_1b
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 727
    :cond_1e
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v1, v2

    goto :goto_7

    .line 729
    :cond_22
    monitor-exit p0

    return v0

    .line 730
    .end local v1    # "p":Landroid/os/Message;
    :catchall_24
    move-exception v0

    monitor-exit p0
    :try_end_26
    .catchall {:try_start_5 .. :try_end_26} :catchall_24

    throw v0
.end method

.method greylist-max-o hasMessages(Landroid/os/Handler;)Z
    .registers 5
    .param p1, "h"    # Landroid/os/Handler;

    .line 752
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 753
    return v0

    .line 756
    :cond_4
    monitor-enter p0

    .line 757
    :try_start_5
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 758
    .local v1, "p":Landroid/os/Message;
    :goto_7
    if-eqz v1, :cond_14

    .line 759
    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v2, p1, :cond_10

    .line 760
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 762
    :cond_10
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v1, v2

    goto :goto_7

    .line 764
    :cond_14
    monitor-exit p0

    return v0

    .line 765
    .end local v1    # "p":Landroid/os/Message;
    :catchall_16
    move-exception v0

    monitor-exit p0
    :try_end_18
    .catchall {:try_start_5 .. :try_end_18} :catchall_16

    throw v0
.end method

.method greylist-max-o hasMessages(Landroid/os/Handler;ILjava/lang/Object;)Z
    .registers 7
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "object"    # Ljava/lang/Object;

    .line 700
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 701
    return v0

    .line 704
    :cond_4
    monitor-enter p0

    .line 705
    :try_start_5
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 706
    .local v1, "p":Landroid/os/Message;
    :goto_7
    if-eqz v1, :cond_1e

    .line 707
    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v2, p1, :cond_1a

    iget v2, v1, Landroid/os/Message;->what:I

    if-ne v2, p2, :cond_1a

    if-eqz p3, :cond_17

    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v2, p3, :cond_1a

    .line 708
    :cond_17
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 710
    :cond_1a
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v1, v2

    goto :goto_7

    .line 712
    :cond_1e
    monitor-exit p0

    return v0

    .line 713
    .end local v1    # "p":Landroid/os/Message;
    :catchall_20
    move-exception v0

    monitor-exit p0
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_20

    throw v0
.end method

.method greylist-max-r hasMessages(Landroid/os/Handler;Ljava/lang/Runnable;Ljava/lang/Object;)Z
    .registers 7
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "r"    # Ljava/lang/Runnable;
    .param p3, "object"    # Ljava/lang/Object;

    .line 735
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 736
    return v0

    .line 739
    :cond_4
    monitor-enter p0

    .line 740
    :try_start_5
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 741
    .local v1, "p":Landroid/os/Message;
    :goto_7
    if-eqz v1, :cond_1e

    .line 742
    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v2, p1, :cond_1a

    iget-object v2, v1, Landroid/os/Message;->callback:Ljava/lang/Runnable;

    if-ne v2, p2, :cond_1a

    if-eqz p3, :cond_17

    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v2, p3, :cond_1a

    .line 743
    :cond_17
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 745
    :cond_1a
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v1, v2

    goto :goto_7

    .line 747
    :cond_1e
    monitor-exit p0

    return v0

    .line 748
    .end local v1    # "p":Landroid/os/Message;
    :catchall_20
    move-exception v0

    monitor-exit p0
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_20

    throw v0
.end method

.method public whitelist isIdle()Z
    .registers 5

    .line 116
    monitor-enter p0

    .line 117
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 118
    .local v0, "now":J
    iget-object v2, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    if-eqz v2, :cond_14

    iget-object v2, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    iget-wide v2, v2, Landroid/os/Message;->when:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_12

    goto :goto_14

    :cond_12
    const/4 v2, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v2, 0x1

    :goto_15
    monitor-exit p0

    return v2

    .line 119
    .end local v0    # "now":J
    :catchall_17
    move-exception v0

    monitor-exit p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_17

    throw v0
.end method

.method public greylist-max-o isPolling()Z
    .registers 2

    .line 168
    monitor-enter p0

    .line 169
    :try_start_1
    invoke-direct {p0}, Landroid/os/MessageQueue;->isPollingLocked()Z

    move-result v0

    monitor-exit p0

    return v0

    .line 170
    :catchall_7
    move-exception v0

    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_7

    throw v0
.end method

.method greylist next()Landroid/os/Message;
    .registers 15

    .line 334
    iget-wide v0, p0, Landroid/os/MessageQueue;->mPtr:J

    .line 335
    .local v0, "ptr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-nez v2, :cond_a

    .line 336
    return-object v3

    .line 339
    :cond_a
    const/4 v2, -0x1

    .line 340
    .local v2, "pendingIdleHandlerCount":I
    const/4 v4, 0x0

    .line 342
    .local v4, "nextPollTimeoutMillis":I
    :goto_c
    if-eqz v4, :cond_11

    .line 343
    invoke-static {}, Landroid/os/Binder;->flushPendingCommands()V

    .line 346
    :cond_11
    invoke-direct {p0, v0, v1, v4}, Landroid/os/MessageQueue;->nativePollOnce(JI)V

    .line 348
    monitor-enter p0

    .line 350
    :try_start_15
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 351
    .local v5, "now":J
    const/4 v7, 0x0

    .line 352
    .local v7, "prevMsg":Landroid/os/Message;
    iget-object v8, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 353
    .local v8, "msg":Landroid/os/Message;
    if-eqz v8, :cond_2e

    iget-object v9, v8, Landroid/os/Message;->target:Landroid/os/Handler;

    if-nez v9, :cond_2e

    .line 356
    :cond_22
    move-object v7, v8

    .line 357
    iget-object v9, v8, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v8, v9

    .line 358
    if-eqz v8, :cond_2e

    invoke-virtual {v8}, Landroid/os/Message;->isAsynchronous()Z

    move-result v9

    if-eqz v9, :cond_22

    .line 360
    :cond_2e
    const/4 v9, 0x1

    if-eqz v8, :cond_6f

    .line 361
    iget-wide v10, v8, Landroid/os/Message;->when:J

    cmp-long v10, v5, v10

    if-gez v10, :cond_43

    .line 363
    iget-wide v10, v8, Landroid/os/Message;->when:J

    sub-long/2addr v10, v5

    const-wide/32 v12, 0x7fffffff

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v4, v10

    goto :goto_70

    .line 366
    :cond_43
    const/4 v10, 0x0

    iput-boolean v10, p0, Landroid/os/MessageQueue;->mBlocked:Z

    .line 367
    if-eqz v7, :cond_53

    .line 368
    iget-object v10, v8, Landroid/os/Message;->next:Landroid/os/Message;

    iput-object v10, v7, Landroid/os/Message;->next:Landroid/os/Message;

    .line 369
    iget-object v10, v7, Landroid/os/Message;->next:Landroid/os/Message;

    if-nez v10, :cond_5d

    .line 370
    iput-object v7, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    goto :goto_5d

    .line 373
    :cond_53
    iget-object v10, v8, Landroid/os/Message;->next:Landroid/os/Message;

    iput-object v10, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 374
    iget-object v10, v8, Landroid/os/Message;->next:Landroid/os/Message;

    if-nez v10, :cond_5d

    .line 375
    iput-object v3, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 378
    :cond_5d
    :goto_5d
    iput-object v3, v8, Landroid/os/Message;->next:Landroid/os/Message;

    .line 380
    invoke-virtual {v8}, Landroid/os/Message;->markInUse()V

    .line 381
    invoke-virtual {v8}, Landroid/os/Message;->isAsynchronous()Z

    move-result v3

    if-eqz v3, :cond_6d

    .line 382
    iget v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    sub-int/2addr v3, v9

    iput v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 384
    :cond_6d
    monitor-exit p0

    return-object v8

    .line 388
    :cond_6f
    const/4 v4, -0x1

    .line 392
    :goto_70
    iget-boolean v10, p0, Landroid/os/MessageQueue;->mQuitting:Z

    if-eqz v10, :cond_79

    .line 393
    invoke-direct {p0}, Landroid/os/MessageQueue;->dispose()V

    .line 394
    monitor-exit p0

    return-object v3

    .line 400
    :cond_79
    if-gez v2, :cond_8e

    iget-object v10, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    if-eqz v10, :cond_87

    iget-object v10, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    iget-wide v10, v10, Landroid/os/Message;->when:J

    cmp-long v10, v5, v10

    if-gez v10, :cond_8e

    .line 402
    :cond_87
    iget-object v10, p0, Landroid/os/MessageQueue;->mIdleHandlers:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    move v2, v10

    .line 404
    :cond_8e
    if-gtz v2, :cond_95

    .line 406
    iput-boolean v9, p0, Landroid/os/MessageQueue;->mBlocked:Z

    .line 407
    monitor-exit p0

    goto/16 :goto_c

    .line 410
    :cond_95
    iget-object v9, p0, Landroid/os/MessageQueue;->mPendingIdleHandlers:[Landroid/os/MessageQueue$IdleHandler;

    if-nez v9, :cond_a2

    .line 411
    const/4 v9, 0x4

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    new-array v9, v9, [Landroid/os/MessageQueue$IdleHandler;

    iput-object v9, p0, Landroid/os/MessageQueue;->mPendingIdleHandlers:[Landroid/os/MessageQueue$IdleHandler;

    .line 413
    :cond_a2
    iget-object v9, p0, Landroid/os/MessageQueue;->mIdleHandlers:Ljava/util/ArrayList;

    iget-object v10, p0, Landroid/os/MessageQueue;->mPendingIdleHandlers:[Landroid/os/MessageQueue$IdleHandler;

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Landroid/os/MessageQueue$IdleHandler;

    iput-object v9, p0, Landroid/os/MessageQueue;->mPendingIdleHandlers:[Landroid/os/MessageQueue$IdleHandler;

    .line 414
    .end local v5    # "now":J
    .end local v7    # "prevMsg":Landroid/os/Message;
    .end local v8    # "msg":Landroid/os/Message;
    monitor-exit p0
    :try_end_af
    .catchall {:try_start_15 .. :try_end_af} :catchall_dd

    .line 418
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_b0
    if-ge v5, v2, :cond_d9

    .line 419
    iget-object v6, p0, Landroid/os/MessageQueue;->mPendingIdleHandlers:[Landroid/os/MessageQueue$IdleHandler;

    aget-object v6, v6, v5

    .line 420
    .local v6, "idler":Landroid/os/MessageQueue$IdleHandler;
    iget-object v7, p0, Landroid/os/MessageQueue;->mPendingIdleHandlers:[Landroid/os/MessageQueue$IdleHandler;

    aput-object v3, v7, v5

    .line 422
    const/4 v7, 0x0

    .line 424
    .local v7, "keep":Z
    :try_start_bb
    invoke-interface {v6}, Landroid/os/MessageQueue$IdleHandler;->queueIdle()Z

    move-result v8
    :try_end_bf
    .catchall {:try_start_bb .. :try_end_bf} :catchall_c1

    move v7, v8

    .line 427
    goto :goto_c9

    .line 425
    :catchall_c1
    move-exception v8

    .line 426
    .local v8, "t":Ljava/lang/Throwable;
    const-string v9, "MessageQueue"

    const-string v10, "IdleHandler threw exception"

    invoke-static {v9, v10, v8}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 429
    .end local v8    # "t":Ljava/lang/Throwable;
    :goto_c9
    if-nez v7, :cond_d6

    .line 430
    monitor-enter p0

    .line 431
    :try_start_cc
    iget-object v8, p0, Landroid/os/MessageQueue;->mIdleHandlers:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 432
    monitor-exit p0

    goto :goto_d6

    :catchall_d3
    move-exception v3

    monitor-exit p0
    :try_end_d5
    .catchall {:try_start_cc .. :try_end_d5} :catchall_d3

    throw v3

    .line 418
    .end local v6    # "idler":Landroid/os/MessageQueue$IdleHandler;
    .end local v7    # "keep":Z
    :cond_d6
    :goto_d6
    add-int/lit8 v5, v5, 0x1

    goto :goto_b0

    .line 437
    .end local v5    # "i":I
    :cond_d9
    const/4 v2, 0x0

    .line 441
    const/4 v4, 0x0

    goto/16 :goto_c

    .line 414
    :catchall_dd
    move-exception v3

    :try_start_de
    monitor-exit p0
    :try_end_df
    .catchall {:try_start_de .. :try_end_df} :catchall_dd

    throw v3
.end method

.method public greylist postSyncBarrier()I
    .registers 3

    .line 493
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Landroid/os/MessageQueue;->postSyncBarrier(J)I

    move-result v0

    return v0
.end method

.method greylist-max-o quit(Z)V
    .registers 4
    .param p1, "safe"    # Z

    .line 446
    iget-boolean v0, p0, Landroid/os/MessageQueue;->mQuitAllowed:Z

    if-eqz v0, :cond_21

    .line 450
    monitor-enter p0

    .line 451
    :try_start_5
    iget-boolean v0, p0, Landroid/os/MessageQueue;->mQuitting:Z

    if-eqz v0, :cond_b

    .line 452
    monitor-exit p0

    return-void

    .line 454
    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/os/MessageQueue;->mQuitting:Z

    .line 456
    if-eqz p1, :cond_14

    .line 457
    invoke-direct {p0}, Landroid/os/MessageQueue;->removeAllFutureMessagesLocked()V

    goto :goto_17

    .line 459
    :cond_14
    invoke-direct {p0}, Landroid/os/MessageQueue;->removeAllMessagesLocked()V

    .line 463
    :goto_17
    iget-wide v0, p0, Landroid/os/MessageQueue;->mPtr:J

    invoke-static {v0, v1}, Landroid/os/MessageQueue;->nativeWake(J)V

    .line 464
    monitor-exit p0

    .line 465
    return-void

    .line 464
    :catchall_1e
    move-exception v0

    monitor-exit p0
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_1e

    throw v0

    .line 447
    :cond_21
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Main thread not allowed to quit."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist removeCallbacksAndEqualMessages(Landroid/os/Handler;Ljava/lang/Object;)V
    .registers 7
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "object"    # Ljava/lang/Object;

    .line 1004
    if-nez p1, :cond_3

    .line 1005
    return-void

    .line 1008
    :cond_3
    monitor-enter p0

    .line 1009
    :try_start_4
    iget-object v0, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 1012
    .local v0, "p":Landroid/os/Message;
    :goto_6
    if-eqz v0, :cond_2b

    iget-object v1, v0, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v1, p1, :cond_2b

    if-eqz p2, :cond_16

    iget-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1013
    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 1014
    :cond_16
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 1015
    .local v1, "n":Landroid/os/Message;
    iput-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 1016
    invoke-virtual {v0}, Landroid/os/Message;->isAsynchronous()Z

    move-result v2

    if-eqz v2, :cond_26

    .line 1017
    iget v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 1019
    :cond_26
    invoke-virtual {v0}, Landroid/os/Message;->recycleUnchecked()V

    .line 1020
    move-object v0, v1

    .line 1021
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_6

    .line 1023
    :cond_2b
    if-nez v0, :cond_31

    .line 1024
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    iput-object v1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 1028
    :cond_31
    :goto_31
    if-eqz v0, :cond_61

    .line 1029
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 1030
    .restart local v1    # "n":Landroid/os/Message;
    if-eqz v1, :cond_5f

    .line 1031
    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v2, p1, :cond_5f

    if-eqz p2, :cond_45

    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5f

    .line 1032
    :cond_45
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 1033
    .local v2, "nn":Landroid/os/Message;
    invoke-virtual {v1}, Landroid/os/Message;->isAsynchronous()Z

    move-result v3

    if-eqz v3, :cond_53

    .line 1034
    iget v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 1036
    :cond_53
    invoke-virtual {v1}, Landroid/os/Message;->recycleUnchecked()V

    .line 1037
    iput-object v2, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 1038
    iget-object v3, v0, Landroid/os/Message;->next:Landroid/os/Message;

    if-nez v3, :cond_31

    .line 1039
    iput-object v0, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    goto :goto_31

    .line 1044
    .end local v2    # "nn":Landroid/os/Message;
    :cond_5f
    move-object v0, v1

    .line 1045
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_31

    .line 1046
    .end local v0    # "p":Landroid/os/Message;
    :cond_61
    monitor-exit p0

    .line 1047
    return-void

    .line 1046
    :catchall_63
    move-exception v0

    monitor-exit p0
    :try_end_65
    .catchall {:try_start_4 .. :try_end_65} :catchall_63

    throw v0
.end method

.method greylist-max-o removeCallbacksAndMessages(Landroid/os/Handler;Ljava/lang/Object;)V
    .registers 7
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "object"    # Ljava/lang/Object;

    .line 958
    if-nez p1, :cond_3

    .line 959
    return-void

    .line 962
    :cond_3
    monitor-enter p0

    .line 963
    :try_start_4
    iget-object v0, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 966
    .local v0, "p":Landroid/os/Message;
    :goto_6
    if-eqz v0, :cond_27

    iget-object v1, v0, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v1, p1, :cond_27

    if-eqz p2, :cond_12

    iget-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v1, p2, :cond_27

    .line 968
    :cond_12
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 969
    .local v1, "n":Landroid/os/Message;
    iput-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 970
    invoke-virtual {v0}, Landroid/os/Message;->isAsynchronous()Z

    move-result v2

    if-eqz v2, :cond_22

    .line 971
    iget v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 973
    :cond_22
    invoke-virtual {v0}, Landroid/os/Message;->recycleUnchecked()V

    .line 974
    move-object v0, v1

    .line 975
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_6

    .line 977
    :cond_27
    if-nez v0, :cond_2d

    .line 978
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    iput-object v1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 982
    :cond_2d
    :goto_2d
    if-eqz v0, :cond_59

    .line 983
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 984
    .restart local v1    # "n":Landroid/os/Message;
    if-eqz v1, :cond_57

    .line 985
    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v2, p1, :cond_57

    if-eqz p2, :cond_3d

    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v2, p2, :cond_57

    .line 986
    :cond_3d
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 987
    .local v2, "nn":Landroid/os/Message;
    invoke-virtual {v1}, Landroid/os/Message;->isAsynchronous()Z

    move-result v3

    if-eqz v3, :cond_4b

    .line 988
    iget v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 990
    :cond_4b
    invoke-virtual {v1}, Landroid/os/Message;->recycleUnchecked()V

    .line 991
    iput-object v2, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 992
    iget-object v3, v0, Landroid/os/Message;->next:Landroid/os/Message;

    if-nez v3, :cond_2d

    .line 993
    iput-object v0, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    goto :goto_2d

    .line 998
    .end local v2    # "nn":Landroid/os/Message;
    :cond_57
    move-object v0, v1

    .line 999
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_2d

    .line 1000
    .end local v0    # "p":Landroid/os/Message;
    :cond_59
    monitor-exit p0

    .line 1001
    return-void

    .line 1000
    :catchall_5b
    move-exception v0

    monitor-exit p0
    :try_end_5d
    .catchall {:try_start_4 .. :try_end_5d} :catchall_5b

    throw v0
.end method

.method blacklist removeEqualMessages(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 8
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "object"    # Ljava/lang/Object;

    .line 816
    if-nez p1, :cond_3

    .line 817
    return-void

    .line 820
    :cond_3
    monitor-enter p0

    .line 821
    :try_start_4
    iget-object v0, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 824
    .local v0, "p":Landroid/os/Message;
    :goto_6
    if-eqz v0, :cond_2f

    iget-object v1, v0, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v1, p1, :cond_2f

    iget v1, v0, Landroid/os/Message;->what:I

    if-ne v1, p2, :cond_2f

    if-eqz p3, :cond_1a

    iget-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 825
    invoke-virtual {p3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 826
    :cond_1a
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 827
    .local v1, "n":Landroid/os/Message;
    iput-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 828
    invoke-virtual {v0}, Landroid/os/Message;->isAsynchronous()Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 829
    iget v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 831
    :cond_2a
    invoke-virtual {v0}, Landroid/os/Message;->recycleUnchecked()V

    .line 832
    move-object v0, v1

    .line 833
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_6

    .line 835
    :cond_2f
    if-nez v0, :cond_35

    .line 836
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    iput-object v1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 840
    :cond_35
    :goto_35
    if-eqz v0, :cond_69

    .line 841
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 842
    .restart local v1    # "n":Landroid/os/Message;
    if-eqz v1, :cond_67

    .line 843
    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v2, p1, :cond_67

    iget v2, v1, Landroid/os/Message;->what:I

    if-ne v2, p2, :cond_67

    if-eqz p3, :cond_4d

    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 844
    invoke-virtual {p3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_67

    .line 845
    :cond_4d
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 846
    .local v2, "nn":Landroid/os/Message;
    invoke-virtual {v1}, Landroid/os/Message;->isAsynchronous()Z

    move-result v3

    if-eqz v3, :cond_5b

    .line 847
    iget v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 849
    :cond_5b
    invoke-virtual {v1}, Landroid/os/Message;->recycleUnchecked()V

    .line 850
    iput-object v2, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 851
    iget-object v3, v0, Landroid/os/Message;->next:Landroid/os/Message;

    if-nez v3, :cond_35

    .line 852
    iput-object v0, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    goto :goto_35

    .line 857
    .end local v2    # "nn":Landroid/os/Message;
    :cond_67
    move-object v0, v1

    .line 858
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_35

    .line 859
    .end local v0    # "p":Landroid/os/Message;
    :cond_69
    monitor-exit p0

    .line 860
    return-void

    .line 859
    :catchall_6b
    move-exception v0

    monitor-exit p0
    :try_end_6d
    .catchall {:try_start_4 .. :try_end_6d} :catchall_6b

    throw v0
.end method

.method blacklist removeEqualMessages(Landroid/os/Handler;Ljava/lang/Runnable;Ljava/lang/Object;)V
    .registers 8
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "r"    # Ljava/lang/Runnable;
    .param p3, "object"    # Ljava/lang/Object;

    .line 910
    if-eqz p1, :cond_71

    if-nez p2, :cond_6

    goto/16 :goto_71

    .line 914
    :cond_6
    monitor-enter p0

    .line 915
    :try_start_7
    iget-object v0, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 918
    .local v0, "p":Landroid/os/Message;
    :goto_9
    if-eqz v0, :cond_32

    iget-object v1, v0, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v1, p1, :cond_32

    iget-object v1, v0, Landroid/os/Message;->callback:Ljava/lang/Runnable;

    if-ne v1, p2, :cond_32

    if-eqz p3, :cond_1d

    iget-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 919
    invoke-virtual {p3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 920
    :cond_1d
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 921
    .local v1, "n":Landroid/os/Message;
    iput-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 922
    invoke-virtual {v0}, Landroid/os/Message;->isAsynchronous()Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 923
    iget v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 925
    :cond_2d
    invoke-virtual {v0}, Landroid/os/Message;->recycleUnchecked()V

    .line 926
    move-object v0, v1

    .line 927
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_9

    .line 929
    :cond_32
    if-nez v0, :cond_38

    .line 930
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    iput-object v1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 934
    :cond_38
    :goto_38
    if-eqz v0, :cond_6c

    .line 935
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 936
    .restart local v1    # "n":Landroid/os/Message;
    if-eqz v1, :cond_6a

    .line 937
    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v2, p1, :cond_6a

    iget-object v2, v1, Landroid/os/Message;->callback:Ljava/lang/Runnable;

    if-ne v2, p2, :cond_6a

    if-eqz p3, :cond_50

    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 938
    invoke-virtual {p3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6a

    .line 939
    :cond_50
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 940
    .local v2, "nn":Landroid/os/Message;
    invoke-virtual {v1}, Landroid/os/Message;->isAsynchronous()Z

    move-result v3

    if-eqz v3, :cond_5e

    .line 941
    iget v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 943
    :cond_5e
    invoke-virtual {v1}, Landroid/os/Message;->recycleUnchecked()V

    .line 944
    iput-object v2, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 945
    iget-object v3, v0, Landroid/os/Message;->next:Landroid/os/Message;

    if-nez v3, :cond_38

    .line 946
    iput-object v0, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    goto :goto_38

    .line 951
    .end local v2    # "nn":Landroid/os/Message;
    :cond_6a
    move-object v0, v1

    .line 952
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_38

    .line 953
    .end local v0    # "p":Landroid/os/Message;
    :cond_6c
    monitor-exit p0

    .line 954
    return-void

    .line 953
    :catchall_6e
    move-exception v0

    monitor-exit p0
    :try_end_70
    .catchall {:try_start_7 .. :try_end_70} :catchall_6e

    throw v0

    .line 911
    :cond_71
    :goto_71
    return-void
.end method

.method public whitelist removeIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V
    .registers 3
    .param p1, "handler"    # Landroid/os/MessageQueue$IdleHandler;

    .line 151
    monitor-enter p0

    .line 152
    :try_start_1
    iget-object v0, p0, Landroid/os/MessageQueue;->mIdleHandlers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 153
    monitor-exit p0

    .line 154
    return-void

    .line 153
    :catchall_8
    move-exception v0

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_8

    throw v0
.end method

.method greylist-max-o removeMessages(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 8
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "object"    # Ljava/lang/Object;

    .line 769
    if-nez p1, :cond_3

    .line 770
    return-void

    .line 773
    :cond_3
    monitor-enter p0

    .line 774
    :try_start_4
    iget-object v0, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 777
    .local v0, "p":Landroid/os/Message;
    :goto_6
    if-eqz v0, :cond_2b

    iget-object v1, v0, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v1, p1, :cond_2b

    iget v1, v0, Landroid/os/Message;->what:I

    if-ne v1, p2, :cond_2b

    if-eqz p3, :cond_16

    iget-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v1, p3, :cond_2b

    .line 779
    :cond_16
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 780
    .local v1, "n":Landroid/os/Message;
    iput-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 781
    invoke-virtual {v0}, Landroid/os/Message;->isAsynchronous()Z

    move-result v2

    if-eqz v2, :cond_26

    .line 782
    iget v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 784
    :cond_26
    invoke-virtual {v0}, Landroid/os/Message;->recycleUnchecked()V

    .line 785
    move-object v0, v1

    .line 786
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_6

    .line 788
    :cond_2b
    if-nez v0, :cond_31

    .line 789
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    iput-object v1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 793
    :cond_31
    :goto_31
    if-eqz v0, :cond_61

    .line 794
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 795
    .restart local v1    # "n":Landroid/os/Message;
    if-eqz v1, :cond_5f

    .line 796
    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v2, p1, :cond_5f

    iget v2, v1, Landroid/os/Message;->what:I

    if-ne v2, p2, :cond_5f

    if-eqz p3, :cond_45

    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v2, p3, :cond_5f

    .line 798
    :cond_45
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 799
    .local v2, "nn":Landroid/os/Message;
    invoke-virtual {v1}, Landroid/os/Message;->isAsynchronous()Z

    move-result v3

    if-eqz v3, :cond_53

    .line 800
    iget v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 802
    :cond_53
    invoke-virtual {v1}, Landroid/os/Message;->recycleUnchecked()V

    .line 803
    iput-object v2, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 804
    iget-object v3, v0, Landroid/os/Message;->next:Landroid/os/Message;

    if-nez v3, :cond_31

    .line 805
    iput-object v0, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    goto :goto_31

    .line 810
    .end local v2    # "nn":Landroid/os/Message;
    :cond_5f
    move-object v0, v1

    .line 811
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_31

    .line 812
    .end local v0    # "p":Landroid/os/Message;
    :cond_61
    monitor-exit p0

    .line 813
    return-void

    .line 812
    :catchall_63
    move-exception v0

    monitor-exit p0
    :try_end_65
    .catchall {:try_start_4 .. :try_end_65} :catchall_63

    throw v0
.end method

.method greylist-max-o removeMessages(Landroid/os/Handler;Ljava/lang/Runnable;Ljava/lang/Object;)V
    .registers 8
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "r"    # Ljava/lang/Runnable;
    .param p3, "object"    # Ljava/lang/Object;

    .line 863
    if-eqz p1, :cond_68

    if-nez p2, :cond_5

    goto :goto_68

    .line 867
    :cond_5
    monitor-enter p0

    .line 868
    :try_start_6
    iget-object v0, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 871
    .local v0, "p":Landroid/os/Message;
    :goto_8
    if-eqz v0, :cond_2d

    iget-object v1, v0, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v1, p1, :cond_2d

    iget-object v1, v0, Landroid/os/Message;->callback:Ljava/lang/Runnable;

    if-ne v1, p2, :cond_2d

    if-eqz p3, :cond_18

    iget-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v1, p3, :cond_2d

    .line 873
    :cond_18
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 874
    .local v1, "n":Landroid/os/Message;
    iput-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 875
    invoke-virtual {v0}, Landroid/os/Message;->isAsynchronous()Z

    move-result v2

    if-eqz v2, :cond_28

    .line 876
    iget v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 878
    :cond_28
    invoke-virtual {v0}, Landroid/os/Message;->recycleUnchecked()V

    .line 879
    move-object v0, v1

    .line 880
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_8

    .line 882
    :cond_2d
    if-nez v0, :cond_33

    .line 883
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    iput-object v1, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 887
    :cond_33
    :goto_33
    if-eqz v0, :cond_63

    .line 888
    iget-object v1, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 889
    .restart local v1    # "n":Landroid/os/Message;
    if-eqz v1, :cond_61

    .line 890
    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-ne v2, p1, :cond_61

    iget-object v2, v1, Landroid/os/Message;->callback:Ljava/lang/Runnable;

    if-ne v2, p2, :cond_61

    if-eqz p3, :cond_47

    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v2, p3, :cond_61

    .line 892
    :cond_47
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    .line 893
    .local v2, "nn":Landroid/os/Message;
    invoke-virtual {v1}, Landroid/os/Message;->isAsynchronous()Z

    move-result v3

    if-eqz v3, :cond_55

    .line 894
    iget v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/os/MessageQueue;->mAsyncMessageCount:I

    .line 896
    :cond_55
    invoke-virtual {v1}, Landroid/os/Message;->recycleUnchecked()V

    .line 897
    iput-object v2, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 898
    iget-object v3, v0, Landroid/os/Message;->next:Landroid/os/Message;

    if-nez v3, :cond_33

    .line 899
    iput-object v0, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    goto :goto_33

    .line 904
    .end local v2    # "nn":Landroid/os/Message;
    :cond_61
    move-object v0, v1

    .line 905
    .end local v1    # "n":Landroid/os/Message;
    goto :goto_33

    .line 906
    .end local v0    # "p":Landroid/os/Message;
    :cond_63
    monitor-exit p0

    .line 907
    return-void

    .line 906
    :catchall_65
    move-exception v0

    monitor-exit p0
    :try_end_67
    .catchall {:try_start_6 .. :try_end_67} :catchall_65

    throw v0

    .line 864
    :cond_68
    :goto_68
    return-void
.end method

.method public whitelist removeOnFileDescriptorEventListener(Ljava/io/FileDescriptor;)V
    .registers 4
    .param p1, "fd"    # Ljava/io/FileDescriptor;

    .line 232
    if-eqz p1, :cond_d

    .line 236
    monitor-enter p0

    .line 237
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_5
    invoke-direct {p0, p1, v0, v1}, Landroid/os/MessageQueue;->updateOnFileDescriptorEventListenerLocked(Ljava/io/FileDescriptor;ILandroid/os/MessageQueue$OnFileDescriptorEventListener;)V

    .line 238
    monitor-exit p0

    .line 239
    return-void

    .line 238
    :catchall_a
    move-exception v0

    monitor-exit p0
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_a

    throw v0

    .line 233
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "fd must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist removeSyncBarrier(I)V
    .registers 7
    .param p1, "token"    # I

    .line 554
    monitor-enter p0

    .line 555
    const/4 v0, 0x0

    .line 556
    .local v0, "prev":Landroid/os/Message;
    :try_start_2
    iget-object v1, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 557
    .local v1, "p":Landroid/os/Message;
    :goto_4
    if-eqz v1, :cond_13

    iget-object v2, v1, Landroid/os/Message;->target:Landroid/os/Handler;

    if-nez v2, :cond_e

    iget v2, v1, Landroid/os/Message;->arg1:I

    if-eq v2, p1, :cond_13

    .line 558
    :cond_e
    move-object v0, v1

    .line 559
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    move-object v1, v2

    goto :goto_4

    .line 561
    :cond_13
    if-eqz v1, :cond_4c

    .line 566
    if-eqz v0, :cond_23

    .line 567
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    iput-object v2, v0, Landroid/os/Message;->next:Landroid/os/Message;

    .line 568
    iget-object v2, v0, Landroid/os/Message;->next:Landroid/os/Message;

    if-nez v2, :cond_21

    .line 569
    iput-object v0, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 571
    :cond_21
    const/4 v2, 0x0

    .local v2, "needWake":Z
    goto :goto_3c

    .line 573
    .end local v2    # "needWake":Z
    :cond_23
    iget-object v2, v1, Landroid/os/Message;->next:Landroid/os/Message;

    iput-object v2, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    .line 574
    iget-object v2, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    if-nez v2, :cond_2e

    .line 575
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/os/MessageQueue;->mLast:Landroid/os/Message;

    .line 577
    :cond_2e
    iget-object v2, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    if-eqz v2, :cond_3b

    iget-object v2, p0, Landroid/os/MessageQueue;->mMessages:Landroid/os/Message;

    iget-object v2, v2, Landroid/os/Message;->target:Landroid/os/Handler;

    if-eqz v2, :cond_39

    goto :goto_3b

    :cond_39
    const/4 v2, 0x0

    goto :goto_3c

    :cond_3b
    :goto_3b
    const/4 v2, 0x1

    .line 579
    .restart local v2    # "needWake":Z
    :goto_3c
    invoke-virtual {v1}, Landroid/os/Message;->recycleUnchecked()V

    .line 583
    if-eqz v2, :cond_4a

    iget-boolean v3, p0, Landroid/os/MessageQueue;->mQuitting:Z

    if-nez v3, :cond_4a

    .line 584
    iget-wide v3, p0, Landroid/os/MessageQueue;->mPtr:J

    invoke-static {v3, v4}, Landroid/os/MessageQueue;->nativeWake(J)V

    .line 586
    .end local v0    # "prev":Landroid/os/Message;
    .end local v1    # "p":Landroid/os/Message;
    .end local v2    # "needWake":Z
    :cond_4a
    monitor-exit p0

    .line 587
    return-void

    .line 562
    .restart local v0    # "prev":Landroid/os/Message;
    .restart local v1    # "p":Landroid/os/Message;
    :cond_4c
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "The specified message queue synchronization  barrier token has not been posted or has already been removed."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/os/MessageQueue;
    .end local p1    # "token":I
    throw v2

    .line 586
    .end local v0    # "prev":Landroid/os/Message;
    .end local v1    # "p":Landroid/os/Message;
    .restart local p0    # "this":Landroid/os/MessageQueue;
    .restart local p1    # "token":I
    :catchall_54
    move-exception v0

    monitor-exit p0
    :try_end_56
    .catchall {:try_start_2 .. :try_end_56} :catchall_54

    throw v0
.end method
