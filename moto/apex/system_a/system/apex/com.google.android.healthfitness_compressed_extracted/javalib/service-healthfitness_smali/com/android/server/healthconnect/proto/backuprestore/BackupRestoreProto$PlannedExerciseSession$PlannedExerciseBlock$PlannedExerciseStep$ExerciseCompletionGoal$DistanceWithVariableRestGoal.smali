.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

.field public static final DISTANCE_FIELD_NUMBER:I = 0x1

.field public static final DURATION_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private distance_:D

.field private duration_:J


# direct methods
.method public static -$$Nest$msetDistance(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;D)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->distance_:D

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetDuration(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->duration_:J

    .line 2
    .line 3
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_53

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    if-eq p0, p1, :cond_42

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3c

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_34

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_31

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_2f

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2e

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2a

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    .line 37
    .line 38
    sput-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 39
    .line 40
    goto :goto_2a

    .line 41
    :catchall_28
    move-exception p0

    .line 42
    goto :goto_2c

    .line 43
    :cond_2a
    :goto_2a
    monitor-exit p1

    .line 44
    return-object p0

    .line 45
    :goto_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_1c .. :try_end_2d} :catchall_28

    .line 46
    throw p0

    .line 47
    :cond_2e
    return-object p0

    .line 48
    :cond_2f
    const/4 p0, 0x0

    .line 49
    throw p0

    .line 50
    :cond_31
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_34
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal$Builder;

    .line 54
    .line 55
    sget-object p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 56
    .line 57
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 58
    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_3c
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 62
    .line 63
    invoke-direct {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 64
    .line 65
    .line 66
    return-object p0

    .line 67
    :cond_42
    const-string p0, "distance_"

    .line 68
    .line 69
    const-string p1, "duration_"

    .line 70
    .line 71
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    const-string p1, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u0000\u0002\u0002"

    .line 76
    .line 77
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 78
    .line 79
    invoke-static {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    return-object p0

    .line 84
    :cond_53
    const/4 p0, 0x1

    .line 85
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    return-object p0
.end method

.method public final getDistance()D
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->distance_:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getDuration()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->duration_:J

    .line 2
    .line 3
    return-wide v0
.end method
