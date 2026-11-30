.class public final Lcom/android/server/appsearch/external/localstorage/ObserverManager;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public volatile mHasNotifications:Z

.field public mLock:Ljava/lang/Object;

.field public mObserversLocked:Ljava/util/Map;


# direct methods
.method public static dispatchAndClearPendingNotificationsLocked(Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mSchemaChanges:Ljava/util/Map;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mDocumentChanges:Ljava/util/Map;

    .line 4
    .line 5
    check-cast v0, Landroid/util/ArrayMap;

    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-eqz v2, :cond_16

    .line 12
    .line 13
    move-object v2, v1

    .line 14
    check-cast v2, Landroid/util/ArrayMap;

    .line 15
    .line 16
    invoke-virtual {v2}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-eqz v2, :cond_16

    .line 21
    .line 22
    return-void

    .line 23
    :cond_16
    new-instance v2, Landroid/util/ArrayMap;

    .line 24
    .line 25
    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object v2, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mSchemaChanges:Ljava/util/Map;

    .line 29
    .line 30
    new-instance v2, Landroid/util/ArrayMap;

    .line 31
    .line 32
    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object v2, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mDocumentChanges:Ljava/util/Map;

    .line 36
    .line 37
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mExecutor:Ljava/util/concurrent/Executor;

    .line 38
    .line 39
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$$ExternalSyntheticLambda0;

    .line 40
    .line 41
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object v0, v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    .line 45
    .line 46
    iput-object p0, v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;

    .line 47
    .line 48
    iput-object v1, v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$$ExternalSyntheticLambda0;->f$2:Ljava/util/Map;

    .line 49
    .line 50
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 51
    .line 52
    .line 53
    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method

.method public static matchesSpec(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverSpec;)Z
    .registers 3

    .line 1
    invoke-virtual {p1}, Landroid/app/appsearch/observer/ObserverSpec;->getFilterSchemas()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_13

    .line 10
    .line 11
    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_11

    .line 16
    .line 17
    goto :goto_13

    .line 18
    :cond_11
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_13
    :goto_13
    const/4 p0, 0x1

    .line 21
    return p0
.end method


# virtual methods
.method public final getObserversForSchemaType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Ljava/util/Set;
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast p0, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Ljava/util/List;

    .line 13
    .line 14
    if-nez p0, :cond_15

    .line 15
    .line 16
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 17
    .line 18
    monitor-exit v0

    .line 19
    return-object p0

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    goto :goto_58

    .line 22
    :cond_15
    new-instance v1, Landroid/util/ArraySet;

    .line 23
    .line 24
    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 25
    .line 26
    .line 27
    new-instance v2, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 30
    .line 31
    .line 32
    invoke-static {p1, p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p2

    .line 36
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    const/4 v2, 0x0

    .line 47
    :goto_2e
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    if-ge v2, v3, :cond_56

    .line 52
    .line 53
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    check-cast v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;

    .line 58
    .line 59
    iget-object v4, v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mObserverSpec:Landroid/app/appsearch/observer/ObserverSpec;

    .line 60
    .line 61
    invoke-static {p3, v4}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->matchesSpec(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverSpec;)Z

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    if-nez v4, :cond_43

    .line 66
    .line 67
    goto :goto_53

    .line 68
    :cond_43
    iget-object v4, v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mListeningPackageAccess:Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 69
    .line 70
    invoke-static {v4, p1, p2, p4, p5}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityUtil;->isSchemaSearchableByCaller(Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Z

    .line 71
    .line 72
    .line 73
    move-result v4

    .line 74
    if-nez v4, :cond_4c

    .line 75
    .line 76
    goto :goto_53

    .line 77
    :cond_4c
    iget-object v3, v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mListeningPackageAccess:Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 78
    .line 79
    iget-object v3, v3, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {v1, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    :goto_53
    add-int/lit8 v2, v2, 0x1

    .line 85
    .line 86
    goto :goto_2e

    .line 87
    :cond_56
    monitor-exit v0

    .line 88
    return-object v1

    .line 89
    :goto_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_3 .. :try_end_59} :catchall_13

    .line 90
    throw p0
.end method

.method public final isPackageObserved(Ljava/lang/String;)Z
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast p0, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    monitor-exit v0

    .line 13
    return p0

    .line 14
    :catchall_d
    move-exception p0

    .line 15
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    .line 16
    throw p0
.end method

.method public final isSchemaTypeObserved(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast p0, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Ljava/util/List;

    .line 13
    .line 14
    const/4 p1, 0x0

    .line 15
    if-nez p0, :cond_14

    .line 16
    .line 17
    monitor-exit v0

    .line 18
    return p1

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    goto :goto_31

    .line 21
    :cond_14
    move v1, p1

    .line 22
    :goto_15
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-ge v1, v2, :cond_2f

    .line 27
    .line 28
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    check-cast v2, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;

    .line 33
    .line 34
    iget-object v2, v2, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mObserverSpec:Landroid/app/appsearch/observer/ObserverSpec;

    .line 35
    .line 36
    invoke-static {p2, v2}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->matchesSpec(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverSpec;)Z

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    if-eqz v2, :cond_2c

    .line 41
    .line 42
    const/4 p0, 0x1

    .line 43
    monitor-exit v0

    .line 44
    return p0

    .line 45
    :cond_2c
    add-int/lit8 v1, v1, 0x1

    .line 46
    .line 47
    goto :goto_15

    .line 48
    :cond_2f
    monitor-exit v0

    .line 49
    return p1

    .line 50
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_12

    .line 51
    throw p0
.end method

.method public final onDocumentChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)V
    .registers 15

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast v1, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, Ljava/util/List;

    .line 13
    .line 14
    if-eqz v1, :cond_8b

    .line 15
    .line 16
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-eqz v2, :cond_17

    .line 21
    .line 22
    goto/16 :goto_8b

    .line 23
    .line 24
    :cond_17
    new-instance v2, Ljava/lang/StringBuilder;

    .line 25
    .line 26
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 27
    .line 28
    .line 29
    invoke-static {p1, p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    const/4 v3, 0x0

    .line 44
    const/4 v4, 0x0

    .line 45
    :goto_2c
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 46
    .line 47
    .line 48
    move-result v5

    .line 49
    if-ge v4, v5, :cond_86

    .line 50
    .line 51
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v5

    .line 55
    check-cast v5, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;

    .line 56
    .line 57
    iget-object v6, v5, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mObserverSpec:Landroid/app/appsearch/observer/ObserverSpec;

    .line 58
    .line 59
    invoke-static {p4, v6}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->matchesSpec(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverSpec;)Z

    .line 60
    .line 61
    .line 62
    move-result v6

    .line 63
    if-nez v6, :cond_41

    .line 64
    .line 65
    goto :goto_83

    .line 66
    :cond_41
    iget-object v6, v5, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mListeningPackageAccess:Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 67
    .line 68
    invoke-static {v6, p1, v2, p6, p7}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityUtil;->isSchemaSearchableByCaller(Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Z

    .line 69
    .line 70
    .line 71
    move-result v6

    .line 72
    if-nez v6, :cond_4a

    .line 73
    .line 74
    goto :goto_83

    .line 75
    :cond_4a
    if-nez v3, :cond_68

    .line 76
    .line 77
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;

    .line 78
    .line 79
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 80
    .line 81
    .line 82
    iput-object p1, v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mPackageName:Ljava/lang/String;

    .line 83
    .line 84
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    iput-object p2, v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mDatabaseName:Ljava/lang/String;

    .line 88
    .line 89
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    iput-object p3, v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mNamespace:Ljava/lang/String;

    .line 93
    .line 94
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    iput-object p4, v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$DocumentChangeGroupKey;->mSchemaName:Ljava/lang/String;

    .line 98
    .line 99
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 100
    .line 101
    .line 102
    goto :goto_68

    .line 103
    :catchall_66
    move-exception p0

    .line 104
    goto :goto_8d

    .line 105
    :cond_68
    :goto_68
    iget-object v6, v5, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mDocumentChanges:Ljava/util/Map;

    .line 106
    .line 107
    check-cast v6, Landroid/util/ArrayMap;

    .line 108
    .line 109
    invoke-virtual {v6, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v6

    .line 113
    check-cast v6, Ljava/util/Set;

    .line 114
    .line 115
    if-nez v6, :cond_80

    .line 116
    .line 117
    new-instance v6, Landroid/util/ArraySet;

    .line 118
    .line 119
    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 120
    .line 121
    .line 122
    iget-object v5, v5, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mDocumentChanges:Ljava/util/Map;

    .line 123
    .line 124
    check-cast v5, Landroid/util/ArrayMap;

    .line 125
    .line 126
    invoke-virtual {v5, v3, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    :cond_80
    invoke-interface {v6, p5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 130
    .line 131
    .line 132
    :goto_83
    add-int/lit8 v4, v4, 0x1

    .line 133
    .line 134
    goto :goto_2c

    .line 135
    :cond_86
    const/4 p1, 0x1

    .line 136
    iput-boolean p1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mHasNotifications:Z

    .line 137
    .line 138
    monitor-exit v0

    .line 139
    return-void

    .line 140
    :cond_8b
    :goto_8b
    monitor-exit v0

    .line 141
    return-void

    .line 142
    :goto_8d
    monitor-exit v0
    :try_end_8e
    .catchall {:try_start_3 .. :try_end_8e} :catchall_66

    .line 143
    throw p0
.end method

.method public final onSchemaChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast v1, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {v1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, Ljava/util/List;

    .line 13
    .line 14
    if-eqz v1, :cond_64

    .line 15
    .line 16
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-eqz v2, :cond_16

    .line 21
    .line 22
    goto :goto_64

    .line 23
    :cond_16
    const/4 v2, 0x0

    .line 24
    const/4 v3, 0x0

    .line 25
    :goto_18
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    if-ge v3, v4, :cond_5f

    .line 30
    .line 31
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v4

    .line 35
    check-cast v4, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;

    .line 36
    .line 37
    iget-object v5, v4, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mListeningPackageAccess:Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 38
    .line 39
    iget-object v5, v5, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v5

    .line 45
    if-nez v5, :cond_2f

    .line 46
    .line 47
    goto :goto_5c

    .line 48
    :cond_2f
    iget-object v5, v4, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mObserverSpec:Landroid/app/appsearch/observer/ObserverSpec;

    .line 49
    .line 50
    invoke-static {p4, v5}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->matchesSpec(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverSpec;)Z

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    if-nez v5, :cond_38

    .line 55
    .line 56
    goto :goto_5c

    .line 57
    :cond_38
    if-nez v2, :cond_41

    .line 58
    .line 59
    invoke-static {p2, p3}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    goto :goto_41

    .line 64
    :catchall_3f
    move-exception p0

    .line 65
    goto :goto_66

    .line 66
    :cond_41
    :goto_41
    iget-object v5, v4, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mSchemaChanges:Ljava/util/Map;

    .line 67
    .line 68
    check-cast v5, Landroid/util/ArrayMap;

    .line 69
    .line 70
    invoke-virtual {v5, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v5

    .line 74
    check-cast v5, Ljava/util/Set;

    .line 75
    .line 76
    if-nez v5, :cond_59

    .line 77
    .line 78
    new-instance v5, Landroid/util/ArraySet;

    .line 79
    .line 80
    invoke-direct {v5}, Landroid/util/ArraySet;-><init>()V

    .line 81
    .line 82
    .line 83
    iget-object v4, v4, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mSchemaChanges:Ljava/util/Map;

    .line 84
    .line 85
    check-cast v4, Landroid/util/ArrayMap;

    .line 86
    .line 87
    invoke-virtual {v4, v2, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    :cond_59
    invoke-interface {v5, p4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    :goto_5c
    add-int/lit8 v3, v3, 0x1

    .line 94
    .line 95
    goto :goto_18

    .line 96
    :cond_5f
    const/4 p1, 0x1

    .line 97
    iput-boolean p1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mHasNotifications:Z

    .line 98
    .line 99
    monitor-exit v0

    .line 100
    return-void

    .line 101
    :cond_64
    :goto_64
    monitor-exit v0

    .line 102
    return-void

    .line 103
    :goto_66
    monitor-exit v0
    :try_end_67
    .catchall {:try_start_3 .. :try_end_67} :catchall_3f

    .line 104
    throw p0
.end method
