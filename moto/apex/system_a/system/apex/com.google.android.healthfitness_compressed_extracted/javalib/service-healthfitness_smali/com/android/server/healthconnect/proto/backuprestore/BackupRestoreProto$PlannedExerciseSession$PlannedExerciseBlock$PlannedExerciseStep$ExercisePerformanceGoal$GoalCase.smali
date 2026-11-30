.class public final enum Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;
.super Ljava/lang/Enum;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

.field public static final enum AMRAP_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

.field public static final enum CADENCE_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

.field public static final enum GOAL_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

.field public static final enum HEART_RATE_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

.field public static final enum POWER_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

.field public static final enum RATE_OF_PERCEIVED_EXERTION_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

.field public static final enum SPEED_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

.field public static final enum UNKNOWN_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

.field public static final enum WEIGHT_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 2
    .line 3
    const-string v1, "POWER_GOAL"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;-><init>(Ljava/lang/String;II)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->POWER_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 11
    .line 12
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 13
    .line 14
    const-string v4, "SPEED_GOAL"

    .line 15
    .line 16
    const/4 v5, 0x2

    .line 17
    invoke-direct {v1, v4, v3, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;-><init>(Ljava/lang/String;II)V

    .line 18
    .line 19
    .line 20
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->SPEED_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 21
    .line 22
    move v3, v2

    .line 23
    new-instance v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 24
    .line 25
    const-string v4, "CADENCE_GOAL"

    .line 26
    .line 27
    const/4 v6, 0x3

    .line 28
    invoke-direct {v2, v4, v5, v6}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;-><init>(Ljava/lang/String;II)V

    .line 29
    .line 30
    .line 31
    sput-object v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->CADENCE_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 32
    .line 33
    move v4, v3

    .line 34
    new-instance v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 35
    .line 36
    const-string v5, "HEART_RATE_GOAL"

    .line 37
    .line 38
    const/4 v7, 0x4

    .line 39
    invoke-direct {v3, v5, v6, v7}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;-><init>(Ljava/lang/String;II)V

    .line 40
    .line 41
    .line 42
    sput-object v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->HEART_RATE_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 43
    .line 44
    move v5, v4

    .line 45
    new-instance v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 46
    .line 47
    const-string v6, "WEIGHT_GOAL"

    .line 48
    .line 49
    const/4 v8, 0x5

    .line 50
    invoke-direct {v4, v6, v7, v8}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;-><init>(Ljava/lang/String;II)V

    .line 51
    .line 52
    .line 53
    sput-object v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->WEIGHT_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 54
    .line 55
    move v6, v5

    .line 56
    new-instance v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 57
    .line 58
    const-string v7, "RATE_OF_PERCEIVED_EXERTION_GOAL"

    .line 59
    .line 60
    const/4 v9, 0x6

    .line 61
    invoke-direct {v5, v7, v8, v9}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;-><init>(Ljava/lang/String;II)V

    .line 62
    .line 63
    .line 64
    sput-object v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->RATE_OF_PERCEIVED_EXERTION_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 65
    .line 66
    move v7, v6

    .line 67
    new-instance v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 68
    .line 69
    const-string v8, "AMRAP_GOAL"

    .line 70
    .line 71
    const/4 v10, 0x7

    .line 72
    invoke-direct {v6, v8, v9, v10}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;-><init>(Ljava/lang/String;II)V

    .line 73
    .line 74
    .line 75
    sput-object v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->AMRAP_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 76
    .line 77
    move v8, v7

    .line 78
    new-instance v7, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 79
    .line 80
    const-string v9, "UNKNOWN_GOAL"

    .line 81
    .line 82
    const/16 v11, 0x8

    .line 83
    .line 84
    invoke-direct {v7, v9, v10, v11}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;-><init>(Ljava/lang/String;II)V

    .line 85
    .line 86
    .line 87
    sput-object v7, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->UNKNOWN_GOAL:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 88
    .line 89
    move v9, v8

    .line 90
    new-instance v8, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 91
    .line 92
    const-string v10, "GOAL_NOT_SET"

    .line 93
    .line 94
    invoke-direct {v8, v10, v11, v9}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;-><init>(Ljava/lang/String;II)V

    .line 95
    .line 96
    .line 97
    sput-object v8, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->GOAL_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 98
    .line 99
    filled-new-array/range {v0 .. v8}, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->$VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 104
    .line 105
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->$VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 8
    .line 9
    return-object v0
.end method
