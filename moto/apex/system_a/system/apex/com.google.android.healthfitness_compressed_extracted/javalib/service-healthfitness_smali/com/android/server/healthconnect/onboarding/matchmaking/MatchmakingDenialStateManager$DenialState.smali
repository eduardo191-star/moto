.class final Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;
.super Ljava/lang/Record;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {}
    }
    componentAnnotations = {
        {},
        {}
    }
    componentNames = {
        "denialCount",
        "pauseStartedTimestamp"
    }
    componentSignatures = {
        null,
        null
    }
    componentTypes = {
        I,
        Ljava/time/Instant;
    }
.end annotation


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field private final denialCount:I

.field private final pauseStartedTimestamp:Ljava/time/Instant;


# direct methods
.method constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    .line 21
    sget-object v1, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    invoke-direct {p0, v0, v1}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;-><init>(ILjava/time/Instant;)V

    return-void
.end method

.method constructor <init>(ILjava/time/Instant;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    if-gez p1, :cond_f

    .line 5
    .line 6
    sget p1, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->MAX_DENIALS_BEFORE_PAUSE:I

    .line 7
    .line 8
    const-string p1, "MatchmakingDenialStateManager"

    .line 9
    .line 10
    const-string v0, "Denial count cannot be negative. Resetting to 0."

    .line 11
    .line 12
    invoke-static {p1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    :cond_f
    iput p1, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->denialCount:I

    .line 17
    .line 18
    iput-object p2, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->pauseStartedTimestamp:Ljava/time/Instant;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final denialCount()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->denialCount:I

    .line 2
    .line 3
    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_32("equals", (Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;, "denialCount;pauseStartedTimestamp", instance-get@Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->denialCount:I, instance-get@Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->pauseStartedTimestamp:Ljava/time/Instant;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_33("hashCode", (Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;)I, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;, "denialCount;pauseStartedTimestamp", instance-get@Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->denialCount:I, instance-get@Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->pauseStartedTimestamp:Ljava/time/Instant;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final pauseStartedTimestamp()Ljava/time/Instant;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->pauseStartedTimestamp:Ljava/time/Instant;

    .line 2
    .line 3
    return-object p0
.end method

.method final toPreferenceString()Ljava/lang/String;
    .registers 4

    .line 1
    const/16 v0, 0xc

    .line 2
    .line 3
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget v1, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->denialCount:I

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->pauseStartedTimestamp:Ljava/time/Instant;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/time/Instant;->toEpochMilli()J

    .line 15
    .line 16
    .line 17
    move-result-wide v1

    .line 18
    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 19
    .line 20
    .line 21
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {p0, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_34("toString", (Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;)Ljava/lang/String;, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;, "denialCount;pauseStartedTimestamp", instance-get@Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->denialCount:I, instance-get@Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager$DenialState;->pauseStartedTimestamp:Ljava/time/Instant;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
