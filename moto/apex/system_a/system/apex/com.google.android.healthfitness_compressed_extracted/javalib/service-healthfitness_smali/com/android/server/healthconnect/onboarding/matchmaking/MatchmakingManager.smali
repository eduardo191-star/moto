.class public final Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

.field public mMatchmakingDenialStateManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;

.field public mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

.field public mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;


# virtual methods
.method public final declared-synchronized getAllAvailableWritingApps(Ljava/util/Set;Ljava/lang/String;)Ljava/util/Map;
    .registers 7

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_d

    .line 7
    .line 8
    sget-object p1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    .line 9
    .line 10
    monitor-exit p0

    .line 11
    return-object p1

    .line 12
    :catchall_b
    move-exception p1

    .line 13
    goto :goto_78

    .line 14
    :cond_d
    :try_start_d
    monitor-enter p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_b

    .line 15
    :try_start_e
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackagesCompatibleWithHealthConnect(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/util/List;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    new-instance v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;

    .line 30
    .line 31
    const/4 v2, 0x2

    .line 32
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;-><init>(I)V

    .line 33
    .line 34
    .line 35
    iput-object p0, v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 36
    .line 37
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 38
    .line 39
    .line 40
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 45
    .line 46
    .line 47
    move-result-object v0
    :try_end_2f
    .catchall {:try_start_e .. :try_end_2f} :catchall_75

    .line 48
    :try_start_2f
    monitor-exit p0

    .line 49
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    new-instance v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;

    .line 54
    .line 55
    const/4 v3, 0x0

    .line 56
    invoke-direct {v1, v3}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;-><init>(I)V

    .line 57
    .line 58
    .line 59
    iput-object p2, v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 60
    .line 61
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 62
    .line 63
    .line 64
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    new-instance v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda3;

    .line 69
    .line 70
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 71
    .line 72
    .line 73
    iput-object p0, v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 74
    .line 75
    iput-object p1, v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda3;->f$1:Ljava/util/Set;

    .line 76
    .line 77
    iput-object p2, v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    .line 78
    .line 79
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 80
    .line 81
    .line 82
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    new-instance p2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda1;

    .line 87
    .line 88
    invoke-direct {p2, v2}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda1;-><init>(I)V

    .line 89
    .line 90
    .line 91
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    new-instance p2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda5;

    .line 96
    .line 97
    invoke-direct {p2, v3}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda5;-><init>(I)V

    .line 98
    .line 99
    .line 100
    new-instance v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda5;

    .line 101
    .line 102
    const/4 v1, 0x1

    .line 103
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda5;-><init>(I)V

    .line 104
    .line 105
    .line 106
    invoke-static {p2, v0}, Ljava/util/stream/Collectors;->toUnmodifiableMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    .line 107
    .line 108
    .line 109
    move-result-object p2

    .line 110
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    check-cast p1, Ljava/util/Map;
    :try_end_73
    .catchall {:try_start_2f .. :try_end_73} :catchall_b

    .line 115
    .line 116
    monitor-exit p0

    .line 117
    return-object p1

    .line 118
    :catchall_75
    move-exception p1

    .line 119
    :try_start_76
    monitor-exit p0
    :try_end_77
    .catchall {:try_start_76 .. :try_end_77} :catchall_75

    .line 120
    :try_start_77
    throw p1

    .line 121
    :goto_78
    monitor-exit p0
    :try_end_79
    .catchall {:try_start_77 .. :try_end_79} :catchall_b

    .line 122
    throw p1
.end method

.method public final getWritePermissionsToMatch(Ljava/util/Set;Ljava/lang/String;)Ljava/util/Set;
    .registers 6

    .line 1
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 6
    .line 7
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    new-instance v1, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda0;

    .line 11
    .line 12
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda0;->f$0:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 16
    .line 17
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 18
    .line 19
    .line 20
    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    new-instance v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;

    .line 25
    .line 26
    const/4 v1, 0x2

    .line 27
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 28
    .line 29
    .line 30
    iput-object p0, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 33
    .line 34
    .line 35
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 40
    .line 41
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 45
    .line 46
    invoke-direct {v2, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;-><init>(I)V

    .line 47
    .line 48
    .line 49
    iput-object v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;->f$0:Ljava/lang/Object;

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 52
    .line 53
    .line 54
    invoke-interface {p1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    check-cast p1, Ljava/util/Set;

    .line 67
    .line 68
    monitor-enter p0

    .line 69
    :try_start_44
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 70
    .line 71
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 72
    .line 73
    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-virtual {v0, p2, v1}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getGrantedHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    .line 78
    .line 79
    .line 80
    move-result-object p2

    .line 81
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 82
    .line 83
    .line 84
    move-result-object p2

    .line 85
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 86
    .line 87
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    new-instance v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda7;

    .line 91
    .line 92
    const/4 v2, 0x1

    .line 93
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda7;-><init>(I)V

    .line 94
    .line 95
    .line 96
    iput-object v0, v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda7;->f$0:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 97
    .line 98
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 99
    .line 100
    .line 101
    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 102
    .line 103
    .line 104
    move-result-object p2

    .line 105
    new-instance v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;

    .line 106
    .line 107
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;-><init>(I)V

    .line 108
    .line 109
    .line 110
    iput-object p1, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 111
    .line 112
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 113
    .line 114
    .line 115
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 120
    .line 121
    .line 122
    move-result-object p2

    .line 123
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object p1

    .line 127
    check-cast p1, Ljava/util/Set;
    :try_end_80
    .catchall {:try_start_44 .. :try_end_80} :catchall_ad

    .line 128
    .line 129
    monitor-exit p0

    .line 130
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 135
    .line 136
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    new-instance p2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;

    .line 140
    .line 141
    const/4 v0, 0x0

    .line 142
    invoke-direct {p2, v0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 143
    .line 144
    .line 145
    iput-object p0, p2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 146
    .line 147
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 148
    .line 149
    .line 150
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 151
    .line 152
    .line 153
    move-result-object p0

    .line 154
    new-instance p1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda1;

    .line 155
    .line 156
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda1;-><init>(I)V

    .line 157
    .line 158
    .line 159
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 160
    .line 161
    .line 162
    move-result-object p0

    .line 163
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 164
    .line 165
    .line 166
    move-result-object p1

    .line 167
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    move-result-object p0

    .line 171
    check-cast p0, Ljava/util/Set;

    .line 172
    .line 173
    return-object p0

    .line 174
    :catchall_ad
    move-exception p1

    .line 175
    :try_start_ae
    monitor-exit p0
    :try_end_af
    .catchall {:try_start_ae .. :try_end_af} :catchall_ad

    .line 176
    throw p1
.end method

.method public final recordMatchmakingDenial(Ljava/lang/String;Ljava/util/Map;)V
    .registers 14

    .line 1
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object p2

    .line 9
    :cond_8
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_d0

    .line 14
    .line 15
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Ljava/util/Map$Entry;

    .line 20
    .line 21
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, Ljava/lang/String;

    .line 26
    .line 27
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    check-cast v0, Ljava/util/List;

    .line 32
    .line 33
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-interface {v0}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    iget-object v2, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 42
    .line 43
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    new-instance v3, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda7;

    .line 47
    .line 48
    const/4 v4, 0x0

    .line 49
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda7;-><init>(I)V

    .line 50
    .line 51
    .line 52
    iput-object v2, v3, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda7;->f$0:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 53
    .line 54
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 55
    .line 56
    .line 57
    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    iget-object v2, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 62
    .line 63
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    new-instance v3, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;

    .line 67
    .line 68
    const/4 v5, 0x1

    .line 69
    invoke-direct {v3, v5}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 70
    .line 71
    .line 72
    iput-object v2, v3, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 73
    .line 74
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 75
    .line 76
    .line 77
    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    new-instance v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda1;

    .line 82
    .line 83
    const/4 v3, 0x3

    .line 84
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda1;-><init>(I)V

    .line 85
    .line 86
    .line 87
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 92
    .line 93
    .line 94
    move-result-object v2

    .line 95
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    check-cast v0, Ljava/util/Set;

    .line 100
    .line 101
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    :goto_68
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 106
    .line 107
    .line 108
    move-result v2

    .line 109
    if-eqz v2, :cond_8

    .line 110
    .line 111
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v2

    .line 115
    check-cast v2, Ljava/lang/Integer;

    .line 116
    .line 117
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 118
    .line 119
    .line 120
    move-result v2

    .line 121
    iget-object v3, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mMatchmakingDenialStateManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;

    .line 122
    .line 123
    monitor-enter v3

    .line 124
    :try_start_7b
    new-instance v6, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;

    .line 125
    .line 126
    invoke-direct {v6, v2, p1, v1}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v3, v6}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->getDenialState(Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;)Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    invoke-virtual {v2}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->denialCount()I

    .line 134
    .line 135
    .line 136
    move-result v7

    .line 137
    invoke-virtual {v2}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->pauseStartedTimestamp()Ljava/time/Instant;

    .line 138
    .line 139
    .line 140
    move-result-object v2

    .line 141
    sget-object v8, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    .line 142
    .line 143
    invoke-virtual {v2, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    move-result v9

    .line 147
    if-eqz v9, :cond_96

    .line 148
    .line 149
    move v9, v4

    .line 150
    goto :goto_a4

    .line 151
    :cond_96
    sget-object v9, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->PAUSE_DURATION:Ljava/time/Duration;

    .line 152
    .line 153
    invoke-virtual {v2, v9}, Ljava/time/Instant;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    .line 154
    .line 155
    .line 156
    move-result-object v9

    .line 157
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 158
    .line 159
    .line 160
    move-result-object v10

    .line 161
    invoke-virtual {v9, v10}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    .line 162
    .line 163
    .line 164
    move-result v9

    .line 165
    :goto_a4
    if-eqz v9, :cond_a9

    .line 166
    .line 167
    move v7, v5

    .line 168
    move-object v2, v8

    .line 169
    goto :goto_ba

    .line 170
    :cond_a9
    add-int/2addr v7, v5

    .line 171
    const/4 v9, 0x2

    .line 172
    if-lt v7, v9, :cond_ba

    .line 173
    .line 174
    invoke-virtual {v2, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result v8

    .line 178
    if-eqz v8, :cond_ba

    .line 179
    .line 180
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 181
    .line 182
    .line 183
    move-result-object v2

    .line 184
    goto :goto_ba

    .line 185
    :catchall_b8
    move-exception p0

    .line 186
    goto :goto_ce

    .line 187
    :cond_ba
    :goto_ba
    new-instance v8, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;

    .line 188
    .line 189
    invoke-direct {v8, v7, v2}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;-><init>(ILjava/time/Instant;)V

    .line 190
    .line 191
    .line 192
    iget-object v2, v3, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 193
    .line 194
    invoke-static {v6}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->getPreferenceKey(Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v6

    .line 198
    invoke-virtual {v8}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->toPreferenceString()Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v7

    .line 202
    invoke-virtual {v2, v6, v7}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_cc
    .catchall {:try_start_7b .. :try_end_cc} :catchall_b8

    .line 203
    .line 204
    .line 205
    monitor-exit v3

    .line 206
    goto :goto_68

    .line 207
    :goto_ce
    :try_start_ce
    monitor-exit v3
    :try_end_cf
    .catchall {:try_start_ce .. :try_end_cf} :catchall_b8

    .line 208
    throw p0

    .line 209
    :cond_d0
    return-void
.end method

.method public final declared-synchronized setupForUser(Lcom/android/server/healthconnect/storage/HealthConnectContext;)V
    .registers 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iput-object p1, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 3
    .line 4
    monitor-exit p0

    .line 5
    return-void

    .line 6
    :catchall_5
    move-exception p1

    .line 7
    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    .line 8
    throw p1
.end method
