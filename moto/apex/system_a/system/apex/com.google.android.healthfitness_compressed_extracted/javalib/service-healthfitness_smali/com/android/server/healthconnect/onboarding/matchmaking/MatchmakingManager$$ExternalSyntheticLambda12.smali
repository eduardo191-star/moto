.class public final synthetic Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

.field public synthetic f$1:Ljava/lang/Object;

.field public synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 7

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_9e

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$1:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, Ljava/util/Set;

    .line 11
    .line 12
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$2:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Landroid/content/pm/PackageInfo;

    .line 15
    .line 16
    check-cast p1, Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    const/4 v2, 0x0

    .line 26
    if-eqz v1, :cond_46

    .line 27
    .line 28
    iget-object v1, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 29
    .line 30
    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    iget-object v4, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    invoke-virtual {v1, p1, v4}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    const/4 v3, -0x1

    .line 49
    if-ne v1, v3, :cond_46

    .line 50
    .line 51
    iget-object v1, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 52
    .line 53
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 54
    .line 55
    iget-object v0, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 56
    .line 57
    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-virtual {v1, p0, p1, v0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I

    .line 62
    .line 63
    .line 64
    move-result p0

    .line 65
    and-int/lit8 p0, p0, 0x2

    .line 66
    .line 67
    if-eqz p0, :cond_45

    .line 68
    .line 69
    goto :goto_46

    .line 70
    :cond_45
    const/4 v2, 0x1

    .line 71
    :cond_46
    :goto_46
    return v2

    .line 72
    :pswitch_47
    iget-object v0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 73
    .line 74
    iget-object v1, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$1:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v1, Ljava/lang/String;

    .line 77
    .line 78
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager$$ExternalSyntheticLambda12;->f$2:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast p0, Ljava/lang/String;

    .line 81
    .line 82
    check-cast p1, Ljava/lang/Integer;

    .line 83
    .line 84
    iget-object v0, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mMatchmakingDenialStateManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;

    .line 85
    .line 86
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 87
    .line 88
    .line 89
    move-result p1

    .line 90
    monitor-enter v0

    .line 91
    :try_start_5a
    new-instance v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;

    .line 92
    .line 93
    invoke-direct {v2, p1, v1, p0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->getDenialState(Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;)Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    invoke-virtual {p0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->pauseStartedTimestamp()Ljava/time/Instant;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    sget-object v1, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    .line 105
    .line 106
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result v1

    .line 110
    const/4 v3, 0x0

    .line 111
    if-eqz v1, :cond_72

    .line 112
    .line 113
    move p1, v3

    .line 114
    goto :goto_80

    .line 115
    :cond_72
    sget-object v1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->PAUSE_DURATION:Ljava/time/Duration;

    .line 116
    .line 117
    invoke-virtual {p1, v1}, Ljava/time/Instant;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 122
    .line 123
    .line 124
    move-result-object v1

    .line 125
    invoke-virtual {p1, v1}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    .line 126
    .line 127
    .line 128
    move-result p1

    .line 129
    :goto_80
    const/4 v1, 0x1

    .line 130
    if-eqz p1, :cond_8e

    .line 131
    .line 132
    iget-object p0, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 133
    .line 134
    invoke-static {v2}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->getPreferenceKey(Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->removeKey(Ljava/lang/String;)V
    :try_end_8c
    .catchall {:try_start_5a .. :try_end_8c} :catchall_9a

    .line 139
    .line 140
    .line 141
    monitor-exit v0

    .line 142
    goto :goto_97

    .line 143
    :cond_8e
    :try_start_8e
    invoke-virtual {p0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->denialCount()I

    .line 144
    .line 145
    .line 146
    move-result p0
    :try_end_92
    .catchall {:try_start_8e .. :try_end_92} :catchall_9a

    .line 147
    const/4 p1, 0x2

    .line 148
    if-lt p0, p1, :cond_96

    .line 149
    .line 150
    move v3, v1

    .line 151
    :cond_96
    monitor-exit v0

    .line 152
    :goto_97
    xor-int/lit8 p0, v3, 0x1

    .line 153
    .line 154
    return p0

    .line 155
    :catchall_9a
    move-exception p0

    .line 156
    :try_start_9b
    monitor-exit v0
    :try_end_9c
    .catchall {:try_start_9b .. :try_end_9c} :catchall_9a

    .line 157
    throw p0

    .line 158
    nop

    .line 159
    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_47
    .end packed-switch
.end method
