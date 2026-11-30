.class Lcom/android/server/media/SessionPriorityList;
.super Ljava/lang/Object;
.source "SessionPriorityList.java"


# instance fields
.field private mCachedVolumeSession:Lcom/android/server/media/MediaCommunicationService$Session2Record;

.field private final mLock:Ljava/lang/Object;

.field private mMediaButtonSession:Lcom/android/server/media/MediaCommunicationService$Session2Record;

.field private final mSessions:Ljava/util/List;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/media/SessionPriorityList;->mLock:Ljava/lang/Object;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    return-void
.end method

.method private findMediaButtonSession(I)Lcom/android/server/media/MediaCommunicationService$Session2Record;
    .registers 6

    .line 185
    iget-object v0, p0, Lcom/android/server/media/SessionPriorityList;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 186
    :try_start_3
    iget-object p0, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :cond_a
    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/media/MediaCommunicationService$Session2Record;

    .line 187
    invoke-virtual {v2}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->getSessionToken()Landroid/media/Session2Token;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/Session2Token;->getUid()I

    move-result v3

    if-eq p1, v3, :cond_21

    goto :goto_a

    :cond_21
    if-nez v1, :cond_a

    move-object v1, v2

    goto :goto_a

    :catchall_25
    move-exception p0

    goto :goto_29

    .line 196
    :cond_27
    monitor-exit v0

    return-object v1

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_25

    throw p0
.end method

.method private updateMediaButtonSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V
    .registers 2

    .line 169
    iput-object p1, p0, Lcom/android/server/media/SessionPriorityList;->mMediaButtonSession:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    return-void
.end method


# virtual methods
.method public addSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V
    .registers 3

    .line 57
    iget-object v0, p0, Lcom/android/server/media/SessionPriorityList;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 58
    :try_start_3
    iget-object p0, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public contains(Lcom/android/server/media/MediaCommunicationService$Session2Record;)Z
    .registers 3

    .line 131
    iget-object v0, p0, Lcom/android/server/media/SessionPriorityList;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 132
    :try_start_3
    iget-object p0, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 133
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public destroyAllSessions()V
    .registers 4

    .line 72
    iget-object v0, p0, Lcom/android/server/media/SessionPriorityList;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 73
    :try_start_3
    iget-object v1, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/media/MediaCommunicationService$Session2Record;

    .line 74
    invoke-virtual {v2}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->close()V

    goto :goto_9

    :catchall_19
    move-exception p0

    goto :goto_22

    .line 76
    :cond_1b
    iget-object p0, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 77
    monitor-exit v0

    return-void

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_19

    throw p0
.end method

.method public destroySessionsByUserId(I)Z
    .registers 8

    .line 82
    iget-object v0, p0, Lcom/android/server/media/SessionPriorityList;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 83
    :try_start_3
    iget-object v1, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    :goto_c
    if-ltz v1, :cond_2b

    .line 84
    iget-object v4, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/media/MediaCommunicationService$Session2Record;

    .line 85
    invoke-virtual {v4}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->getUserId()I

    move-result v5

    if-ne v5, p1, :cond_28

    .line 86
    iget-object v3, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 87
    invoke-virtual {v4}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->close()V

    move v3, v2

    goto :goto_28

    :catchall_26
    move-exception p0

    goto :goto_2d

    :cond_28
    :goto_28
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    .line 91
    :cond_2b
    monitor-exit v0

    return v3

    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_26

    throw p0
.end method

.method public getAllTokens()Ljava/util/List;
    .registers 4

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 97
    iget-object v1, p0, Lcom/android/server/media/SessionPriorityList;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 98
    :try_start_8
    iget-object p0, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/media/MediaCommunicationService$Session2Record;

    .line 99
    invoke-virtual {v2}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->getSessionToken()Landroid/media/Session2Token;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :catchall_22
    move-exception p0

    goto :goto_26

    .line 101
    :cond_24
    monitor-exit v1

    return-object v0

    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_22

    throw p0
.end method

.method public getTokensByUserId(I)Ljava/util/List;
    .registers 6

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 107
    iget-object v1, p0, Lcom/android/server/media/SessionPriorityList;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 108
    :try_start_8
    iget-object p0, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_e
    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/media/MediaCommunicationService$Session2Record;

    .line 109
    invoke-virtual {v2}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->getUserId()I

    move-result v3

    if-ne v3, p1, :cond_e

    .line 110
    invoke-virtual {v2}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->getSessionToken()Landroid/media/Session2Token;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 113
    :cond_2a
    monitor-exit v1

    return-object v0

    :goto_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_8 .. :try_end_2d} :catchall_28

    throw p0
.end method

.method public onPlaybackStateChanged(Lcom/android/server/media/MediaCommunicationService$Session2Record;Z)V
    .registers 5

    const/4 v0, 0x0

    if-eqz p2, :cond_22

    .line 138
    iget-object p2, p0, Lcom/android/server/media/SessionPriorityList;->mLock:Ljava/lang/Object;

    monitor-enter p2

    .line 139
    :try_start_6
    iget-object v1, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 140
    iget-object v1, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {v1, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 145
    monitor-exit p2

    goto :goto_2b

    :catchall_15
    move-exception p0

    goto :goto_20

    .line 142
    :cond_17
    const-string p0, "SessionPriorityList"

    const-string p1, "onPlaybackStateChanged: Ignoring unknown session"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    monitor-exit p2

    return-void

    .line 145
    :goto_20
    monitor-exit p2
    :try_end_21
    .catchall {:try_start_6 .. :try_end_21} :catchall_15

    throw p0

    .line 146
    :cond_22
    invoke-virtual {p1, v0}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->checkPlaybackActiveState(Z)Z

    move-result p2

    if-eqz p2, :cond_2b

    const/4 p2, 0x0

    .line 148
    iput-object p2, p0, Lcom/android/server/media/SessionPriorityList;->mCachedVolumeSession:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    .line 155
    :cond_2b
    :goto_2b
    iget-object p2, p0, Lcom/android/server/media/SessionPriorityList;->mMediaButtonSession:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    if-eqz p2, :cond_56

    .line 156
    invoke-virtual {p2}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->getSessionToken()Landroid/media/Session2Token;

    move-result-object p2

    invoke-virtual {p2}, Landroid/media/Session2Token;->getUid()I

    move-result p2

    .line 157
    invoke-virtual {p1}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->getSessionToken()Landroid/media/Session2Token;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/Session2Token;->getUid()I

    move-result p1

    if-ne p2, p1, :cond_56

    .line 158
    iget-object p1, p0, Lcom/android/server/media/SessionPriorityList;->mMediaButtonSession:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    .line 159
    invoke-virtual {p1}, Lcom/android/server/media/MediaCommunicationService$Session2Record;->getSessionToken()Landroid/media/Session2Token;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/Session2Token;->getUid()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/media/SessionPriorityList;->findMediaButtonSession(I)Lcom/android/server/media/MediaCommunicationService$Session2Record;

    move-result-object p1

    .line 160
    iget-object p2, p0, Lcom/android/server/media/SessionPriorityList;->mMediaButtonSession:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    if-eq p1, p2, :cond_56

    .line 163
    invoke-direct {p0, p1}, Lcom/android/server/media/SessionPriorityList;->updateMediaButtonSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V

    :cond_56
    return-void
.end method

.method public removeSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V
    .registers 4

    .line 63
    iget-object v0, p0, Lcom/android/server/media/SessionPriorityList;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 64
    :try_start_3
    iget-object v1, p0, Lcom/android/server/media/SessionPriorityList;->mSessions:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 65
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_12

    .line 66
    iget-object v0, p0, Lcom/android/server/media/SessionPriorityList;->mMediaButtonSession:Lcom/android/server/media/MediaCommunicationService$Session2Record;

    if-ne p1, v0, :cond_11

    const/4 p1, 0x0

    .line 67
    invoke-direct {p0, p1}, Lcom/android/server/media/SessionPriorityList;->updateMediaButtonSession(Lcom/android/server/media/MediaCommunicationService$Session2Record;)V

    :cond_11
    return-void

    :catchall_12
    move-exception p0

    .line 65
    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p0
.end method
