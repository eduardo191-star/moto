.class public final Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/usage/StorageStatsManagerLocal$StorageStatsAugmenter;


# instance fields
.field public mStorageStatsCacheRefreshLock:Ljava/util/concurrent/locks/ReentrantLock;

.field public synthetic this$0:Lcom/android/server/appsearch/AppSearchManagerService;


# virtual methods
.method public final augmentStatsForPackageForUser(Landroid/content/pm/PackageStats;Ljava/lang/String;Landroid/os/UserHandle;Z)V
    .registers 10

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    :try_start_9
    iget-object p4, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 11
    .line 12
    invoke-static {p4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 13
    .line 14
    .line 15
    move-result-object p4

    .line 16
    invoke-virtual {p4, p3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->isUserLocked(Landroid/os/UserHandle;)Z

    .line 17
    .line 18
    .line 19
    move-result p4

    .line 20
    if-eqz p4, :cond_16

    .line 21
    .line 22
    return-void

    .line 23
    :cond_16
    iget-object p4, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 24
    .line 25
    invoke-static {p4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 26
    .line 27
    .line 28
    move-result-object p4

    .line 29
    invoke-virtual {p4, p3}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstanceOrNull(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 30
    .line 31
    .line 32
    move-result-object p4

    .line 33
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 34
    .line 35
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchEnvironment(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/app/appsearch/AppSearchEnvironment;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 40
    .line 41
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmContext(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/content/Context;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    invoke-interface {v0, v1, p3}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 50
    .line 51
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    invoke-virtual {v1, v0, p3}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getOrCreateUserStorageInfoInstance(Landroid/content/Context;Landroid/os/UserHandle;)Lcom/android/server/appsearch/UserStorageInfo;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    invoke-virtual {p0, p4, v0}, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->refreshCachedStorageInfoIfNecessary(Lcom/android/server/appsearch/AppSearchUserInstance;Lcom/android/server/appsearch/UserStorageInfo;)V

    .line 60
    .line 61
    .line 62
    iget-wide v1, p1, Landroid/content/pm/PackageStats;->dataSize:J

    .line 63
    .line 64
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/UserStorageInfo;->getSizeBytesForPackage(Ljava/lang/String;)J

    .line 65
    .line 66
    .line 67
    move-result-wide v3

    .line 68
    add-long/2addr v1, v3

    .line 69
    iput-wide v1, p1, Landroid/content/pm/PackageStats;->dataSize:J
    :try_end_46
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_9 .. :try_end_46} :catch_47
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_46} :catch_47
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_46} :catch_47

    .line 70
    .line 71
    return-void

    .line 72
    :catch_47
    move-exception p0

    .line 73
    new-instance p1, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    const-string p4, "Unable to augment storage stats for "

    .line 76
    .line 77
    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    const-string p3, " packageName "

    .line 84
    .line 85
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    const-string p2, "AppSearchManagerService"

    .line 96
    .line 97
    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    .line 99
    .line 100
    invoke-static {p0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 101
    .line 102
    .line 103
    return-void
.end method

.method public final augmentStatsForUid(Landroid/content/pm/PackageStats;IZ)V
    .registers 9

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 5
    .line 6
    .line 7
    move-result-object p3

    .line 8
    :try_start_7
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 9
    .line 10
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {v0, p3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->isUserLocked(Landroid/os/UserHandle;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_14

    .line 19
    .line 20
    goto :goto_5c

    .line 21
    :cond_14
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 22
    .line 23
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmPackageManager(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/content/pm/PackageManager;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    if-nez v0, :cond_21

    .line 32
    .line 33
    goto :goto_5c

    .line 34
    :cond_21
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 35
    .line 36
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    invoke-virtual {v1, p3}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstanceOrNull(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 45
    .line 46
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchEnvironment(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/app/appsearch/AppSearchEnvironment;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 51
    .line 52
    invoke-static {v3}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmContext(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/content/Context;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    invoke-interface {v2, v3, p3}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 61
    .line 62
    invoke-static {v3}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    invoke-virtual {v3, v2, p3}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getOrCreateUserStorageInfoInstance(Landroid/content/Context;Landroid/os/UserHandle;)Lcom/android/server/appsearch/UserStorageInfo;

    .line 67
    .line 68
    .line 69
    move-result-object p3

    .line 70
    invoke-virtual {p0, v1, p3}, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->refreshCachedStorageInfoIfNecessary(Lcom/android/server/appsearch/AppSearchUserInstance;Lcom/android/server/appsearch/UserStorageInfo;)V

    .line 71
    .line 72
    .line 73
    const/4 p0, 0x0

    .line 74
    :goto_49
    array-length v1, v0

    .line 75
    if-ge p0, v1, :cond_5c

    .line 76
    .line 77
    iget-wide v1, p1, Landroid/content/pm/PackageStats;->dataSize:J

    .line 78
    .line 79
    aget-object v3, v0, p0

    .line 80
    .line 81
    invoke-virtual {p3, v3}, Lcom/android/server/appsearch/UserStorageInfo;->getSizeBytesForPackage(Ljava/lang/String;)J

    .line 82
    .line 83
    .line 84
    move-result-wide v3

    .line 85
    add-long/2addr v1, v3

    .line 86
    iput-wide v1, p1, Landroid/content/pm/PackageStats;->dataSize:J
    :try_end_57
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_7 .. :try_end_57} :catch_5a
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_57} :catch_5a
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_57} :catch_5a

    .line 87
    .line 88
    add-int/lit8 p0, p0, 0x1

    .line 89
    .line 90
    goto :goto_49

    .line 91
    :catch_5a
    move-exception p0

    .line 92
    goto :goto_5d

    .line 93
    :cond_5c
    :goto_5c
    return-void

    .line 94
    :goto_5d
    new-instance p1, Ljava/lang/StringBuilder;

    .line 95
    .line 96
    const-string p3, "Unable to augment storage stats for uid "

    .line 97
    .line 98
    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    const-string p2, "AppSearchManagerService"

    .line 109
    .line 110
    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    .line 112
    .line 113
    invoke-static {p0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 114
    .line 115
    .line 116
    return-void
.end method

.method public final augmentStatsForUser(Landroid/content/pm/PackageStats;Landroid/os/UserHandle;)V
    .registers 7

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    :try_start_6
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 8
    .line 9
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/util/ServiceImplHelper;->isUserLocked(Landroid/os/UserHandle;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_13

    .line 18
    .line 19
    return-void

    .line 20
    :cond_13
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 21
    .line 22
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstanceOrNull(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 31
    .line 32
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchEnvironment(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/app/appsearch/AppSearchEnvironment;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 37
    .line 38
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmContext(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/content/Context;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-interface {v1, v2, p2}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 47
    .line 48
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    invoke-virtual {v2, v1, p2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getOrCreateUserStorageInfoInstance(Landroid/content/Context;Landroid/os/UserHandle;)Lcom/android/server/appsearch/UserStorageInfo;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    invoke-virtual {p0, v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->refreshCachedStorageInfoIfNecessary(Lcom/android/server/appsearch/AppSearchUserInstance;Lcom/android/server/appsearch/UserStorageInfo;)V

    .line 57
    .line 58
    .line 59
    iget-wide v2, p1, Landroid/content/pm/PackageStats;->dataSize:J

    .line 60
    .line 61
    invoke-virtual {v1}, Lcom/android/server/appsearch/UserStorageInfo;->getTotalSizeBytes()J

    .line 62
    .line 63
    .line 64
    move-result-wide v0

    .line 65
    add-long/2addr v2, v0

    .line 66
    iput-wide v2, p1, Landroid/content/pm/PackageStats;->dataSize:J
    :try_end_43
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_6 .. :try_end_43} :catch_44
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_43} :catch_44
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_43} :catch_44

    .line 67
    .line 68
    return-void

    .line 69
    :catch_44
    move-exception p0

    .line 70
    new-instance p1, Ljava/lang/StringBuilder;

    .line 71
    .line 72
    const-string v0, "Unable to augment storage stats for "

    .line 73
    .line 74
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    const-string p2, "AppSearchManagerService"

    .line 85
    .line 86
    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    .line 88
    .line 89
    invoke-static {p0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public final refreshCachedStorageInfoIfNecessary(Lcom/android/server/appsearch/AppSearchUserInstance;Lcom/android/server/appsearch/UserStorageInfo;)V
    .registers 8

    .line 1
    if-nez p1, :cond_3

    .line 2
    .line 3
    goto :goto_38

    .line 4
    :cond_3
    invoke-virtual {p2}, Lcom/android/server/appsearch/UserStorageInfo;->isCacheEmpty()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_a

    .line 9
    .line 10
    goto :goto_38

    .line 11
    :cond_a
    const/4 v0, 0x0

    .line 12
    :try_start_b
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->mStorageStatsCacheRefreshLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 13
    .line 14
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 15
    .line 16
    const-wide/16 v3, 0x64

    .line 17
    .line 18
    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock(JLjava/util/concurrent/TimeUnit;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_2a

    .line 23
    .line 24
    invoke-virtual {p2}, Lcom/android/server/appsearch/UserStorageInfo;->isCacheEmpty()Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-eqz v1, :cond_31

    .line 29
    .line 30
    iget-object p1, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 31
    .line 32
    const/4 v1, 0x0

    .line 33
    invoke-virtual {p1, v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getRawStorageInfoProto(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/UserStorageInfo;->updateStorageInfoCache(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;)V

    .line 38
    .line 39
    .line 40
    goto :goto_31

    .line 41
    :catchall_28
    move-exception p1

    .line 42
    goto :goto_39

    .line 43
    :cond_2a
    const-string p1, "AppSearchManagerService"

    .line 44
    .line 45
    const-string p2, "StorageStatsAugmenter timed out waiting on cache refresh."

    .line 46
    .line 47
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catchall {:try_start_b .. :try_end_31} :catchall_28

    .line 48
    .line 49
    .line 50
    :cond_31
    :goto_31
    if-eqz v0, :cond_38

    .line 51
    .line 52
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->mStorageStatsCacheRefreshLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 53
    .line 54
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 55
    .line 56
    .line 57
    :cond_38
    :goto_38
    return-void

    .line 58
    :goto_39
    if-eqz v0, :cond_40

    .line 59
    .line 60
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->mStorageStatsCacheRefreshLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 61
    .line 62
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 63
    .line 64
    .line 65
    :cond_40
    throw p1
.end method
