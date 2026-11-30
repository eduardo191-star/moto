.class public final Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final DENIAL_PREFERENCE_PREFIX:Ljava/lang/String; = "matchmaking_denial_state"

.field static final MAX_DENIALS_BEFORE_PAUSE:I = 0x2

.field static final PAUSE_DURATION:Ljava/time/Duration;


# instance fields
.field public mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-wide/16 v0, 0x5a

    .line 2
    .line 3
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->PAUSE_DURATION:Ljava/time/Duration;

    .line 8
    .line 9
    return-void
.end method

.method public static getPreferenceKey(Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;)Ljava/lang/String;
    .registers 4

    .line 1
    const/4 v0, 0x4

    .line 2
    new-array v0, v0, [Ljava/lang/CharSequence;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    const-string v2, "matchmaking_denial_state"

    .line 6
    .line 7
    aput-object v2, v0, v1

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    iget-object v2, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;->callingPackageName:Ljava/lang/String;

    .line 11
    .line 12
    aput-object v2, v0, v1

    .line 13
    .line 14
    const/4 v1, 0x2

    .line 15
    iget-object v2, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;->matchingPackageName:Ljava/lang/String;

    .line 16
    .line 17
    aput-object v2, v0, v1

    .line 18
    .line 19
    iget p0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;->dataCategory:I

    .line 20
    .line 21
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    const/4 v1, 0x3

    .line 26
    aput-object p0, v0, v1

    .line 27
    .line 28
    const-string p0, "_"

    .line 29
    .line 30
    invoke-static {p0, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method


# virtual methods
.method public final getDenialState(Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;)Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->getPreferenceKey(Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialKey;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    if-nez p0, :cond_12

    .line 12
    .line 13
    new-instance p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;

    .line 14
    .line 15
    invoke-direct {p0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;-><init>()V

    .line 16
    .line 17
    .line 18
    return-object p0

    .line 19
    :cond_12
    sget p1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->$r8$clinit:I

    .line 20
    .line 21
    const-string p1, "MatchmakingDenialStateManager"

    .line 22
    .line 23
    :try_start_16
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-virtual {v0, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    .line 28
    .line 29
    .line 30
    move-result-object v0
    :try_end_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_1e} :catch_48

    .line 31
    array-length v1, v0

    .line 32
    const/16 v2, 0xc

    .line 33
    .line 34
    if-eq v1, v2, :cond_32

    .line 35
    .line 36
    const-string v0, "Malformed denial state preference string: "

    .line 37
    .line 38
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    new-instance p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;

    .line 46
    .line 47
    invoke-direct {p0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;-><init>()V

    .line 48
    .line 49
    .line 50
    return-object p0

    .line 51
    :cond_32
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 56
    .line 57
    .line 58
    move-result p1

    .line 59
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    .line 60
    .line 61
    .line 62
    move-result-wide v0

    .line 63
    new-instance p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;

    .line 64
    .line 65
    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    invoke-direct {p0, p1, v0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;-><init>(ILjava/time/Instant;)V

    .line 70
    .line 71
    .line 72
    return-object p0

    .line 73
    :catch_48
    move-exception v0

    .line 74
    const-string v1, "Invalid Base64 format in denial state preference string: "

    .line 75
    .line 76
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    invoke-static {p1, p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    .line 82
    .line 83
    new-instance p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;

    .line 84
    .line 85
    invoke-direct {p0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;-><init>()V

    .line 86
    .line 87
    .line 88
    return-object p0
.end method

.method public final declared-synchronized setupForUser()V
    .registers 1

    .line 1
    monitor-enter p0

    .line 2
    monitor-exit p0

    .line 3
    return-void
.end method
