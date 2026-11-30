.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

.field public static final END_TIME_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RATE_OF_PERCEIVED_EXERTION_FIELD_NUMBER:I = 0x7

.field public static final REPETITIONS_COUNT_FIELD_NUMBER:I = 0x4

.field public static final SEGMENT_TYPE_FIELD_NUMBER:I = 0x3

.field public static final SET_INDEX_FIELD_NUMBER:I = 0x6

.field public static final START_TIME_FIELD_NUMBER:I = 0x1

.field public static final WEIGHT_FIELD_NUMBER:I = 0x5


# instance fields
.field private bitField0_:I

.field private endTime_:J

.field private rateOfPerceivedExertion_:F

.field private repetitionsCount_:I

.field private segmentType_:I

.field private setIndex_:I

.field private startTime_:J

.field private weight_:D


# direct methods
.method public static -$$Nest$msetEndTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->endTime_:J

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetRateOfPerceivedExertion(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;F)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->rateOfPerceivedExertion_:F

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetRepetitionsCount(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->repetitionsCount_:I

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetSegmentType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->segmentType_:I

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetSetIndex(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->setIndex_:I

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetStartTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->startTime_:J

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetWeight(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;D)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->weight_:D

    .line 8
    .line 9
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 10

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_60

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2f

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment$Builder;

    .line 55
    .line 56
    sget-object p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 57
    .line 58
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 59
    .line 60
    .line 61
    return-object p0

    .line 62
    :cond_3d
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 63
    .line 64
    invoke-direct {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 65
    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_43
    const-string v0, "bitField0_"

    .line 69
    .line 70
    const-string v1, "startTime_"

    .line 71
    .line 72
    const-string v2, "endTime_"

    .line 73
    .line 74
    const-string v3, "segmentType_"

    .line 75
    .line 76
    const-string v4, "repetitionsCount_"

    .line 77
    .line 78
    const-string v5, "weight_"

    .line 79
    .line 80
    const-string v6, "setIndex_"

    .line 81
    .line 82
    const-string v7, "rateOfPerceivedExertion_"

    .line 83
    .line 84
    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    const-string p1, "\u0000\u0007\u0000\u0001\u0001\u0007\u0007\u0000\u0000\u0000\u0001\u0002\u0002\u0002\u0003\u0004\u0004\u0004\u0005\u1000\u0000\u0006\u1004\u0001\u0007\u1001\u0002"

    .line 89
    .line 90
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 91
    .line 92
    invoke-static {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    return-object p0

    .line 97
    :cond_60
    const/4 p0, 0x1

    .line 98
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0
.end method

.method public final getEndTime()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->endTime_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getRateOfPerceivedExertion()F
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->rateOfPerceivedExertion_:F

    .line 2
    .line 3
    return p0
.end method

.method public final getRepetitionsCount()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->repetitionsCount_:I

    .line 2
    .line 3
    return p0
.end method

.method public final getSegmentType()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->segmentType_:I

    .line 2
    .line 3
    return p0
.end method

.method public final getSetIndex()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->setIndex_:I

    .line 2
    .line 3
    return p0
.end method

.method public final getStartTime()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->startTime_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getWeight()D
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->weight_:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public final hasRateOfPerceivedExertion()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x4

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public final hasSetIndex()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x2

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public final hasWeight()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->bitField0_:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    and-int/2addr p0, v0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return v0

    .line 8
    :cond_7
    const/4 p0, 0x0

    .line 9
    return p0
.end method
