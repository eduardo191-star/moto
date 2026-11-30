.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final ACTIVE_CALORIES_BURNED_GOAL_FIELD_NUMBER:I = 0x6

.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

.field public static final DISTANCE_GOAL_FIELD_NUMBER:I = 0x1

.field public static final DISTANCE_WITH_VARIABLE_REST_GOAL_FIELD_NUMBER:I = 0x7

.field public static final DURATION_GOAL_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final REPETITIONS_GOAL_FIELD_NUMBER:I = 0x4

.field public static final STEPS_GOAL_FIELD_NUMBER:I = 0x2

.field public static final TOTAL_CALORIES_BURNED_GOAL_FIELD_NUMBER:I = 0x5

.field public static final UNKNOWN_GOAL_FIELD_NUMBER:I = 0x9

.field public static final UNSPECIFIED_GOAL_FIELD_NUMBER:I = 0x8


# instance fields
.field private goalCase_:I

.field private goal_:Ljava/lang/Object;


# direct methods
.method public static -$$Nest$msetActiveCaloriesBurnedGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 5
    .line 6
    const/4 p1, 0x6

    .line 7
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetDistanceGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 5
    .line 6
    const/4 p1, 0x1

    .line 7
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetDistanceWithVariableRestGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 5
    .line 6
    const/4 p1, 0x7

    .line 7
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetDurationGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 5
    .line 6
    const/4 p1, 0x3

    .line 7
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetRepetitionsGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 5
    .line 6
    const/4 p1, 0x4

    .line 7
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetStepsGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 5
    .line 6
    const/4 p1, 0x2

    .line 7
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetTotalCaloriesBurnedGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 5
    .line 6
    const/4 p1, 0x5

    .line 7
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetUnknownGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$UnknownGoal;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 8
    .line 9
    const/16 p1, 0x9

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 12
    .line 13
    return-void
.end method

.method public static -$$Nest$msetUnspecifiedGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$UnspecifiedGoal;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 8
    .line 9
    const/16 p1, 0x8

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 12
    .line 13
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 6
    .line 7
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 13

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_66

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    if-eq p0, p1, :cond_43

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3d

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_35

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_32

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_30

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2f

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2b

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    .line 37
    .line 38
    sput-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 39
    .line 40
    goto :goto_2b

    .line 41
    :catchall_28
    move-exception v0

    .line 42
    move-object p0, v0

    .line 43
    goto :goto_2d

    .line 44
    :cond_2b
    :goto_2b
    monitor-exit p1

    .line 45
    return-object p0

    .line 46
    :goto_2d
    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_28

    .line 47
    throw p0

    .line 48
    :cond_2f
    return-object p0

    .line 49
    :cond_30
    const/4 p0, 0x0

    .line 50
    throw p0

    .line 51
    :cond_32
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 55
    .line 56
    sget-object p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 57
    .line 58
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 59
    .line 60
    .line 61
    return-object p0

    .line 62
    :cond_3d
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 63
    .line 64
    invoke-direct {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;-><init>()V

    .line 65
    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_43
    const-string v0, "goal_"

    .line 69
    .line 70
    const-string v1, "goalCase_"

    .line 71
    .line 72
    const-class v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;

    .line 73
    .line 74
    const-class v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;

    .line 75
    .line 76
    const-class v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;

    .line 77
    .line 78
    const-class v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;

    .line 79
    .line 80
    const-class v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;

    .line 81
    .line 82
    const-class v7, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;

    .line 83
    .line 84
    const-class v8, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 85
    .line 86
    const-class v9, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$UnspecifiedGoal;

    .line 87
    .line 88
    const-class v10, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$UnknownGoal;

    .line 89
    .line 90
    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    const-string p1, "\u0000\t\u0001\u0000\u0001\t\t\u0000\u0000\u0000\u0001<\u0000\u0002<\u0000\u0003<\u0000\u0004<\u0000\u0005<\u0000\u0006<\u0000\u0007<\u0000\u0008<\u0000\t<\u0000"

    .line 95
    .line 96
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 97
    .line 98
    invoke-static {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0

    .line 103
    :cond_66
    const/4 p0, 0x1

    .line 104
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    return-object p0
.end method

.method public final getActiveCaloriesBurnedGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 2
    .line 3
    const/4 v1, 0x6

    .line 4
    if-ne v0, v1, :cond_a

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final getDistanceGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-ne v0, v1, :cond_a

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final getDistanceWithVariableRestGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 2
    .line 3
    const/4 v1, 0x7

    .line 4
    if-ne v0, v1, :cond_a

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final getDurationGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    if-ne v0, v1, :cond_a

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final getGoalCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_26

    .line 4
    .line 5
    .line 6
    const/4 p0, 0x0

    .line 7
    return-object p0

    .line 8
    :pswitch_7
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;->UNKNOWN_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 9
    .line 10
    return-object p0

    .line 11
    :pswitch_a
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;->UNSPECIFIED_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 12
    .line 13
    return-object p0

    .line 14
    :pswitch_d
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;->DISTANCE_WITH_VARIABLE_REST_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 15
    .line 16
    return-object p0

    .line 17
    :pswitch_10
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;->ACTIVE_CALORIES_BURNED_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 18
    .line 19
    return-object p0

    .line 20
    :pswitch_13
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;->TOTAL_CALORIES_BURNED_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 21
    .line 22
    return-object p0

    .line 23
    :pswitch_16
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;->REPETITIONS_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 24
    .line 25
    return-object p0

    .line 26
    :pswitch_19
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;->DURATION_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 27
    .line 28
    return-object p0

    .line 29
    :pswitch_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;->STEPS_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 30
    .line 31
    return-object p0

    .line 32
    :pswitch_1f
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;->DISTANCE_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 33
    .line 34
    return-object p0

    .line 35
    :pswitch_22
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;->GOAL_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 36
    .line 37
    return-object p0

    .line 38
    nop

    .line 39
    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
        :pswitch_a
        :pswitch_7
    .end packed-switch
.end method

.method public final getRepetitionsGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    if-ne v0, v1, :cond_a

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final getStepsGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    if-ne v0, v1, :cond_a

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final getTotalCaloriesBurnedGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goalCase_:I

    .line 2
    .line 3
    const/4 v1, 0x5

    .line 4
    if-ne v0, v1, :cond_a

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->goal_:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method
