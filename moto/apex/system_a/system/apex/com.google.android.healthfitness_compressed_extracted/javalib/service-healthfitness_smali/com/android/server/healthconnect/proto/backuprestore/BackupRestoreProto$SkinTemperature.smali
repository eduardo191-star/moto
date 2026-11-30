.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final BASELINE_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

.field public static final MEASUREMENT_LOCATION_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SAMPLE_FIELD_NUMBER:I = 0x3


# instance fields
.field private baseline_:D

.field private measurementLocation_:I

.field private sample_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method public static -$$Nest$maddAllSample(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;Ljava/lang/Iterable;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->sample_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_15

    .line 9
    .line 10
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    mul-int/lit8 v1, v1, 0x2

    .line 15
    .line 16
    invoke-interface {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->sample_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    :cond_15
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->sample_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 23
    .line 24
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public static -$$Nest$msetBaseline(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;D)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->baseline_:D

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetMeasurementLocation(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->measurementLocation_:I

    .line 2
    .line 3
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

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
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->sample_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_57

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2e

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_34
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$Builder;

    .line 54
    .line 55
    sget-object p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 56
    .line 57
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 58
    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_3c
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 62
    .line 63
    invoke-direct {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;-><init>()V

    .line 64
    .line 65
    .line 66
    return-object p0

    .line 67
    :cond_42
    const-string p0, "measurementLocation_"

    .line 68
    .line 69
    const-string p1, "baseline_"

    .line 70
    .line 71
    const-string v0, "sample_"

    .line 72
    .line 73
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;

    .line 74
    .line 75
    filled-new-array {p0, p1, v0, v1}, [Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    const-string p1, "\u0000\u0003\u0000\u0000\u0001\u0003\u0003\u0000\u0001\u0000\u0001\u0004\u0002\u0000\u0003\u001b"

    .line 80
    .line 81
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 82
    .line 83
    invoke-static {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    return-object p0

    .line 88
    :cond_57
    const/4 p0, 0x1

    .line 89
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    return-object p0
.end method

.method public final getBaseline()D
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->baseline_:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getMeasurementLocation()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->measurementLocation_:I

    .line 2
    .line 3
    return p0
.end method

.method public final getSampleList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->sample_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method
