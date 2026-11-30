.class public Lcom/motorola/datacollection/DataCollectionRegistry;
.super Ljava/lang/Object;
.source "DataCollectionRegistry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/datacollection/DataCollectionRegistry$Record;,
        Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;
    }
.end annotation


# static fields
.field private static final blacklist ACTION_NEW_LOG:I = 0x0

.field private static final blacklist MAX_BUFFER_SIZE:I = 0x1400

.field private static final blacklist TAG:Ljava/lang/String; = "DataCollectionRegistry"


# instance fields
.field private blacklist mHandler:Landroid/os/Handler;

.field private blacklist mNotifier:Landroid/os/HandlerThread;

.field private final blacklist mRecords:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/motorola/datacollection/DataCollectionRegistry$Record;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mRegistered:Z

.field private blacklist sb:Ljava/lang/StringBuffer;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mhandleNotifyEventLog(Lcom/motorola/datacollection/DataCollectionRegistry;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/datacollection/DataCollectionRegistry;->handleNotifyEventLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mremove(Lcom/motorola/datacollection/DataCollectionRegistry;Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/datacollection/DataCollectionRegistry;->remove(Landroid/os/IBinder;)V

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRegistered:Z

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    .line 46
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->sb:Ljava/lang/StringBuffer;

    .line 55
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DataCollection Notifier"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mNotifier:Landroid/os/HandlerThread;

    .line 56
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mNotifier:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 57
    new-instance v0, Lcom/motorola/datacollection/DataCollectionRegistry$1;

    iget-object v1, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mNotifier:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/motorola/datacollection/DataCollectionRegistry$1;-><init>(Lcom/motorola/datacollection/DataCollectionRegistry;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mHandler:Landroid/os/Handler;

    .line 67
    return-void
.end method

.method private blacklist handleNotifyEventLog(Ljava/lang/String;)V
    .registers 7
    .param p1, "log"    # Ljava/lang/String;

    .line 140
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    monitor-enter v0

    .line 141
    :try_start_3
    iget-object v1, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_b
    if-ltz v1, :cond_24

    .line 142
    iget-object v2, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/datacollection/DataCollectionRegistry$Record;
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_26

    .line 144
    .local v2, "r":Lcom/motorola/datacollection/DataCollectionRegistry$Record;
    :try_start_15
    iget-object v3, v2, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->callback:Lcom/motorola/datacollection/IDataCollectionListener;

    invoke-interface {v3, p1}, Lcom/motorola/datacollection/IDataCollectionListener;->onEventLog(Ljava/lang/String;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1a} :catch_1b
    .catchall {:try_start_15 .. :try_end_1a} :catchall_26

    .line 147
    goto :goto_21

    .line 145
    :catch_1b
    move-exception v3

    .line 146
    .local v3, "ex":Landroid/os/RemoteException;
    :try_start_1c
    iget-object v4, v2, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->binder:Landroid/os/IBinder;

    invoke-direct {p0, v4}, Lcom/motorola/datacollection/DataCollectionRegistry;->remove(Landroid/os/IBinder;)V

    .line 141
    .end local v2    # "r":Lcom/motorola/datacollection/DataCollectionRegistry$Record;
    .end local v3    # "ex":Landroid/os/RemoteException;
    :goto_21
    add-int/lit8 v1, v1, -0x1

    goto :goto_b

    .line 149
    .end local v1    # "i":I
    :cond_24
    monitor-exit v0

    .line 150
    return-void

    .line 149
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_26

    throw v1
.end method

.method private blacklist remove(Landroid/os/IBinder;)V
    .registers 9
    .param p1, "binder"    # Landroid/os/IBinder;

    .line 117
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    monitor-enter v0

    .line 118
    :try_start_3
    iget-object v1, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 119
    .local v1, "recordCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v1, :cond_2a

    .line 120
    iget-object v3, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/motorola/datacollection/DataCollectionRegistry$Record;

    .line 121
    .local v3, "r":Lcom/motorola/datacollection/DataCollectionRegistry$Record;
    iget-object v4, v3, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->binder:Landroid/os/IBinder;

    if-ne v4, p1, :cond_27

    .line 122
    iget-object v4, v3, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->binder:Landroid/os/IBinder;

    iget-object v5, v3, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->dw:Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;

    const/4 v6, 0x0

    invoke-interface {v4, v5, v6}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 123
    iget-object v4, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 124
    monitor-exit v0

    return-void

    .line 119
    .end local v3    # "r":Lcom/motorola/datacollection/DataCollectionRegistry$Record;
    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 127
    .end local v1    # "recordCount":I
    .end local v2    # "i":I
    :cond_2a
    monitor-exit v0

    .line 128
    return-void

    .line 127
    :catchall_2c
    move-exception v1

    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_2c

    throw v1
.end method


# virtual methods
.method public blacklist listen(Lcom/motorola/datacollection/IDataCollectionListener;Z)V
    .registers 11
    .param p1, "callback"    # Lcom/motorola/datacollection/IDataCollectionListener;
    .param p2, "flag"    # Z

    .line 83
    if-eqz p2, :cond_5f

    .line 84
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    monitor-enter v0

    .line 86
    const/4 v1, 0x0

    .line 88
    .local v1, "r":Lcom/motorola/datacollection/DataCollectionRegistry$Record;
    :try_start_6
    invoke-interface {p1}, Lcom/motorola/datacollection/IDataCollectionListener;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 89
    .local v2, "b":Landroid/os/IBinder;
    iget-object v3, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 90
    .local v3, "N":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_11
    if-ge v4, v3, :cond_24

    .line 91
    iget-object v5, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/motorola/datacollection/DataCollectionRegistry$Record;

    move-object v1, v5

    .line 92
    iget-object v5, v1, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->binder:Landroid/os/IBinder;

    if-ne v2, v5, :cond_21

    .line 93
    goto :goto_5a

    .line 90
    :cond_21
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 96
    .end local v4    # "i":I
    :cond_24
    new-instance v4, Lcom/motorola/datacollection/DataCollectionRegistry$Record;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/motorola/datacollection/DataCollectionRegistry$Record;-><init>(Lcom/motorola/datacollection/DataCollectionRegistry$Record-IA;)V

    move-object v1, v4

    .line 97
    iput-object v2, v1, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->binder:Landroid/os/IBinder;

    .line 98
    iput-object p1, v1, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->callback:Lcom/motorola/datacollection/IDataCollectionListener;

    .line 99
    iget-object v4, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRecords:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRegistered:Z
    :try_end_37
    .catchall {:try_start_6 .. :try_end_37} :catchall_5c

    .line 102
    :try_start_37
    new-instance v4, Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;

    iget-object v5, v1, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->binder:Landroid/os/IBinder;

    invoke-direct {v4, p0, v5}, Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;-><init>(Lcom/motorola/datacollection/DataCollectionRegistry;Landroid/os/IBinder;)V

    .line 103
    .local v4, "dw":Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;
    iput-object v4, v1, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->dw:Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;

    .line 104
    iget-object v5, v1, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->binder:Landroid/os/IBinder;

    iget-object v6, v1, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->dw:Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;

    const/4 v7, 0x0

    invoke-interface {v5, v6, v7}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 105
    iget-object v5, v1, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->callback:Lcom/motorola/datacollection/IDataCollectionListener;

    iget-object v6, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lcom/motorola/datacollection/IDataCollectionListener;->onOldLogs(Ljava/lang/String;)V
    :try_end_53
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_53} :catch_54
    .catchall {:try_start_37 .. :try_end_53} :catchall_5c

    .line 108
    .end local v4    # "dw":Lcom/motorola/datacollection/DataCollectionRegistry$DeathWatcher;
    goto :goto_5a

    .line 106
    :catch_54
    move-exception v4

    .line 107
    .local v4, "ex":Landroid/os/RemoteException;
    :try_start_55
    iget-object v5, v1, Lcom/motorola/datacollection/DataCollectionRegistry$Record;->binder:Landroid/os/IBinder;

    invoke-direct {p0, v5}, Lcom/motorola/datacollection/DataCollectionRegistry;->remove(Landroid/os/IBinder;)V

    .line 110
    .end local v1    # "r":Lcom/motorola/datacollection/DataCollectionRegistry$Record;
    .end local v2    # "b":Landroid/os/IBinder;
    .end local v3    # "N":I
    .end local v4    # "ex":Landroid/os/RemoteException;
    :goto_5a
    monitor-exit v0

    goto :goto_66

    :catchall_5c
    move-exception v1

    monitor-exit v0
    :try_end_5e
    .catchall {:try_start_55 .. :try_end_5e} :catchall_5c

    throw v1

    .line 112
    :cond_5f
    invoke-interface {p1}, Lcom/motorola/datacollection/IDataCollectionListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/datacollection/DataCollectionRegistry;->remove(Landroid/os/IBinder;)V

    .line 114
    :goto_66
    return-void
.end method

.method public blacklist notifyEventLog(Ljava/lang/String;)V
    .registers 7
    .param p1, "log"    # Ljava/lang/String;

    .line 131
    iget-boolean v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mRegistered:Z

    if-nez v0, :cond_40

    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    const/16 v1, 0x1400

    if-ge v0, v1, :cond_40

    .line 132
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 133
    .local v0, "now":J
    iget-object v2, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->sb:Ljava/lang/StringBuffer;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "time:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 134
    return-void

    .line 136
    .end local v0    # "now":J
    :cond_40
    iget-object v0, p0, Lcom/motorola/datacollection/DataCollectionRegistry;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 137
    return-void
.end method
