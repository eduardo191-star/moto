.class public final synthetic Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;->$r8$classId:I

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
    .registers 7

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_b4

    .line 6
    .line 7
    .line 8
    check-cast p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;

    .line 9
    .line 10
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 11
    .line 12
    iget-object v0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 13
    .line 14
    monitor-enter v0

    .line 15
    :try_start_e
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    iput-object v2, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 19
    .line 20
    iget-object v1, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmUnlocker:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;

    .line 21
    .line 22
    iget-object v3, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 23
    .line 24
    iget-object v3, v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 25
    .line 26
    monitor-enter v3
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_45

    .line 27
    const/4 v4, 0x0

    .line 28
    :try_start_1b
    iput-boolean v4, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mIsVmAvailable:Z

    .line 29
    .line 30
    monitor-exit v3
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_4e

    .line 31
    :try_start_1e
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 32
    .line 33
    iget-object v1, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mUserInstancesLocked:Ljava/util/Map;

    .line 34
    .line 35
    check-cast v1, Landroid/util/ArrayMap;

    .line 36
    .line 37
    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    :goto_2c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-eqz v3, :cond_47

    .line 50
    .line 51
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    check-cast v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;

    .line 56
    .line 57
    iget-object v4, v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mLock:Ljava/lang/Object;

    .line 58
    .line 59
    monitor-enter v4
    :try_end_3b
    .catchall {:try_start_1e .. :try_end_3b} :catchall_45

    .line 60
    :try_start_3b
    iput-object v2, v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mEngineLocked:Lcom/android/isolated_storage_service/IIcingSearchEngine;

    .line 61
    .line 62
    const/4 v5, 0x1

    .line 63
    iput-boolean v5, v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$UserInstance;->mRequiresReInitializationLocked:Z

    .line 64
    .line 65
    monitor-exit v4

    .line 66
    goto :goto_2c

    .line 67
    :catchall_42
    move-exception p0

    .line 68
    monitor-exit v4
    :try_end_44
    .catchall {:try_start_3b .. :try_end_44} :catchall_42

    .line 69
    :try_start_44
    throw p0

    .line 70
    :catchall_45
    move-exception p0

    .line 71
    goto :goto_51

    .line 72
    :cond_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_44 .. :try_end_48} :catchall_45

    .line 73
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 74
    .line 75
    invoke-static {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->-$$Nest$mreplaceVmIcingInstances(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;)V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :catchall_4e
    move-exception p0

    .line 80
    :try_start_4f
    monitor-exit v3
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    .line 81
    :try_start_50
    throw p0

    .line 82
    :goto_51
    monitor-exit v0
    :try_end_52
    .catchall {:try_start_50 .. :try_end_52} :catchall_45

    .line 83
    throw p0

    .line 84
    :pswitch_53
    check-cast p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;

    .line 85
    .line 86
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 87
    .line 88
    iget-object v0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 89
    .line 90
    monitor-enter v0

    .line 91
    :try_start_5a
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 92
    .line 93
    const/4 v2, 0x0

    .line 94
    iput-object v2, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 95
    .line 96
    monitor-exit v0
    :try_end_60
    .catchall {:try_start_5a .. :try_end_60} :catchall_66

    .line 97
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 98
    .line 99
    invoke-static {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->-$$Nest$mreplaceVmIcingInstances(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;)V

    .line 100
    .line 101
    .line 102
    return-void

    .line 103
    :catchall_66
    move-exception p0

    .line 104
    :try_start_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    .line 105
    throw p0

    .line 106
    :pswitch_69
    check-cast p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 107
    .line 108
    const-string v0, "IsolatedStorageServiceM"

    .line 109
    .line 110
    const-string v1, "Isolated storage service VM status: "

    .line 111
    .line 112
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 113
    .line 114
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    .line 115
    .line 116
    .line 117
    move-result v2

    .line 118
    if-eqz v2, :cond_ae

    .line 119
    .line 120
    :try_start_77
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 121
    .line 122
    if-nez v2, :cond_85

    .line 123
    .line 124
    const-string v1, "Isolated storage service not connected"

    .line 125
    .line 126
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    .line 128
    .line 129
    goto :goto_9c

    .line 130
    :catchall_81
    move-exception v0

    .line 131
    goto :goto_a8

    .line 132
    :catch_83
    move-exception v1

    .line 133
    goto :goto_a2

    .line 134
    :cond_85
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 135
    .line 136
    check-cast v2, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 137
    .line 138
    invoke-virtual {v2}, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->getVmStatus()I

    .line 139
    .line 140
    .line 141
    move-result v2

    .line 142
    new-instance v3, Ljava/lang/StringBuilder;

    .line 143
    .line 144
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 145
    .line 146
    .line 147
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v1

    .line 154
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_77 .. :try_end_9c} :catch_83
    .catch Ljava/lang/OutOfMemoryError; {:try_start_77 .. :try_end_9c} :catch_83
    .catchall {:try_start_77 .. :try_end_9c} :catchall_81

    .line 155
    .line 156
    .line 157
    :goto_9c
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 158
    .line 159
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 160
    .line 161
    .line 162
    goto :goto_b3

    .line 163
    :goto_a2
    :try_start_a2
    const-string v2, "Unable to get VM status"

    .line 164
    .line 165
    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a7
    .catchall {:try_start_a2 .. :try_end_a7} :catchall_81

    .line 166
    .line 167
    .line 168
    goto :goto_9c

    .line 169
    :goto_a8
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 170
    .line 171
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 172
    .line 173
    .line 174
    throw v0

    .line 175
    :cond_ae
    const-string p0, "Unable to lock mLock in checkVmStatus"

    .line 176
    .line 177
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    .line 179
    .line 180
    :goto_b3
    return-void

    .line 181
    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_69
        :pswitch_53
    .end packed-switch
.end method
