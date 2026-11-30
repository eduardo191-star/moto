.class public final synthetic Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

.field public synthetic f$1:[Ljava/lang/String;

.field public synthetic f$2:Landroid/os/UserHandle;


# virtual methods
.method public final run()V
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda2;->f$1:[Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda2;->f$2:Landroid/os/UserHandle;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    array-length v2, v1

    .line 11
    const/4 v3, 0x0

    .line 12
    :goto_b
    if-ge v3, v2, :cond_57

    .line 13
    .line 14
    aget-object v4, v1, v3

    .line 15
    .line 16
    iget-object v5, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 17
    .line 18
    monitor-enter v5

    .line 19
    :try_start_12
    iget-object v6, v5, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 20
    .line 21
    invoke-virtual {v6}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 22
    .line 23
    .line 24
    move-result-object v6

    .line 25
    invoke-virtual {v6, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v6

    .line 29
    if-eqz v6, :cond_51

    .line 30
    .line 31
    iget-object v6, v5, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserManager:Landroid/os/UserManager;

    .line 32
    .line 33
    invoke-virtual {v6, p0}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    .line 34
    .line 35
    .line 36
    move-result v6

    .line 37
    if-nez v6, :cond_27

    .line 38
    .line 39
    goto :goto_51

    .line 40
    :cond_27
    monitor-enter v5
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_4f

    .line 41
    :try_start_28
    invoke-virtual {v5}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 42
    .line 43
    .line 44
    move-result-object v6

    .line 45
    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 46
    .line 47
    .line 48
    move-result-object v6

    .line 49
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 50
    .line 51
    .line 52
    move-result-object v6

    .line 53
    :goto_34
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 54
    .line 55
    .line 56
    move-result v7

    .line 57
    if-eqz v7, :cond_4a

    .line 58
    .line 59
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v7

    .line 63
    check-cast v7, Ljava/lang/Integer;

    .line 64
    .line 65
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 66
    .line 67
    .line 68
    move-result v7

    .line 69
    invoke-virtual {v5, v4, v7}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->maybeRemoveAppFromPriorityList(Ljava/lang/String;I)V
    :try_end_47
    .catchall {:try_start_28 .. :try_end_47} :catchall_48

    .line 70
    .line 71
    .line 72
    goto :goto_34

    .line 73
    :catchall_48
    move-exception p0

    .line 74
    goto :goto_4d

    .line 75
    :cond_4a
    :try_start_4a
    monitor-exit v5
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_4f

    .line 76
    monitor-exit v5

    .line 77
    goto :goto_52

    .line 78
    :goto_4d
    :try_start_4d
    monitor-exit v5
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_48

    .line 79
    :try_start_4e
    throw p0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_4f

    .line 80
    :catchall_4f
    move-exception p0

    .line 81
    goto :goto_55

    .line 82
    :cond_51
    :goto_51
    monitor-exit v5

    .line 83
    :goto_52
    add-int/lit8 v3, v3, 0x1

    .line 84
    .line 85
    goto :goto_b

    .line 86
    :goto_55
    :try_start_55
    monitor-exit v5
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_4f

    .line 87
    throw p0

    .line 88
    :cond_57
    return-void
.end method
