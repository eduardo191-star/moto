.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final ALTITUDE_FIELD_NUMBER:I = 0x6

.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

.field public static final HORIZONTAL_ACCURACY_FIELD_NUMBER:I = 0x4

.field public static final LATITUDE_FIELD_NUMBER:I = 0x2

.field public static final LONGITUDE_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final TIME_FIELD_NUMBER:I = 0x1

.field public static final VERTICAL_ACCURACY_FIELD_NUMBER:I = 0x5


# instance fields
.field private altitude_:D

.field private horizontalAccuracy_:D

.field private latitude_:D

.field private longitude_:D

.field private time_:J

.field private verticalAccuracy_:D


# direct methods
.method public static -$$Nest$msetAltitude(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;D)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->altitude_:D

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetHorizontalAccuracy(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;D)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->horizontalAccuracy_:D

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetLatitude(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;D)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->latitude_:D

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetLongitude(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;D)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->longitude_:D

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->time_:J

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetVerticalAccuracy(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;D)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->verticalAccuracy_:D

    .line 2
    .line 3
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 8

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_5c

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2f

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location$Builder;

    .line 55
    .line 56
    sget-object p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 57
    .line 58
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 59
    .line 60
    .line 61
    return-object p0

    .line 62
    :cond_3d
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 63
    .line 64
    invoke-direct {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 65
    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_43
    const-string v0, "time_"

    .line 69
    .line 70
    const-string v1, "latitude_"

    .line 71
    .line 72
    const-string v2, "longitude_"

    .line 73
    .line 74
    const-string v3, "horizontalAccuracy_"

    .line 75
    .line 76
    const-string v4, "verticalAccuracy_"

    .line 77
    .line 78
    const-string v5, "altitude_"

    .line 79
    .line 80
    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    const-string p1, "\u0000\u0006\u0000\u0000\u0001\u0006\u0006\u0000\u0000\u0000\u0001\u0002\u0002\u0000\u0003\u0000\u0004\u0000\u0005\u0000\u0006\u0000"

    .line 85
    .line 86
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 87
    .line 88
    invoke-static {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    return-object p0

    .line 93
    :cond_5c
    const/4 p0, 0x1

    .line 94
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    return-object p0
.end method

.method public final getAltitude()D
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->altitude_:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getHorizontalAccuracy()D
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->horizontalAccuracy_:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getLatitude()D
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->latitude_:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getLongitude()D
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->longitude_:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getTime()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->time_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getVerticalAccuracy()D
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->verticalAccuracy_:D

    .line 2
    .line 3
    return-wide v0
.end method
