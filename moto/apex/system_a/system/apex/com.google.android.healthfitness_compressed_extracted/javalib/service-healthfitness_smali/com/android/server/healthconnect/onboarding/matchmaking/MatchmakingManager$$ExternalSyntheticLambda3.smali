.class public final synthetic Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

.field public synthetic f$1:Ljava/util/Set;

.field public synthetic f$2:Ljava/lang/String;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda3;->f$1:Ljava/util/Set;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    .line 6
    .line 7
    check-cast p1, Landroid/content/pm/PackageInfo;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    iget-object v2, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 13
    .line 14
    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    iget-object v4, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 19
    .line 20
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    new-instance v5, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;

    .line 24
    .line 25
    const/4 v6, 0x1

    .line 26
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 27
    .line 28
    .line 29
    iput-object v4, v5, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 30
    .line 31
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 32
    .line 33
    .line 34
    invoke-interface {v3, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    new-instance v4, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda1;

    .line 39
    .line 40
    invoke-direct {v4, v6}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda1;-><init>(I)V

    .line 41
    .line 42
    .line 43
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    invoke-interface {v3}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    new-instance v4, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;

    .line 52
    .line 53
    const/4 v5, 0x0

    .line 54
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;-><init>(I)V

    .line 55
    .line 56
    .line 57
    iput-object v0, v4, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 58
    .line 59
    iput-object p0, v4, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$1:Ljava/lang/Object;

    .line 60
    .line 61
    iput-object v2, v4, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$2:Ljava/lang/Object;

    .line 62
    .line 63
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 64
    .line 65
    .line 66
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    check-cast p0, Ljava/util/Set;

    .line 79
    .line 80
    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    new-instance v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda13;

    .line 85
    .line 86
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 87
    .line 88
    .line 89
    iput-object v0, v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 90
    .line 91
    iput-object p0, v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda13;->f$1:Ljava/util/Set;

    .line 92
    .line 93
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 94
    .line 95
    .line 96
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 101
    .line 102
    .line 103
    move-result-object v1

    .line 104
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    check-cast p0, Ljava/util/Set;

    .line 109
    .line 110
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    .line 111
    .line 112
    .line 113
    move-result v1

    .line 114
    if-eqz v1, :cond_7c

    .line 115
    .line 116
    iget-object p0, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 117
    .line 118
    sget-object p1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 119
    .line 120
    invoke-static {p0, p1}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    return-object p0

    .line 125
    :cond_7c
    iget-object v1, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 126
    .line 127
    invoke-static {v1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    .line 128
    .line 129
    .line 130
    move-result-object v1

    .line 131
    new-instance v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;

    .line 132
    .line 133
    invoke-direct {v2, v6}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;-><init>(I)V

    .line 134
    .line 135
    .line 136
    iput-object v0, v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 137
    .line 138
    iput-object p0, v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$1:Ljava/lang/Object;

    .line 139
    .line 140
    iput-object p1, v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$2:Ljava/lang/Object;

    .line 141
    .line 142
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 143
    .line 144
    .line 145
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 154
    .line 155
    .line 156
    move-result-object p0

    .line 157
    check-cast p0, Ljava/util/Set;

    .line 158
    .line 159
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 160
    .line 161
    invoke-static {p1, p0}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 162
    .line 163
    .line 164
    move-result-object p0

    .line 165
    return-object p0
.end method
