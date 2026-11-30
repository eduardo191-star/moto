.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final CLIENT_RECORD_ID_FIELD_NUMBER:I = 0x5

.field public static final CLIENT_RECORD_VERSION_FIELD_NUMBER:I = 0x6

.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

.field public static final DEVICE_TYPE_FIELD_NUMBER:I = 0x9

.field public static final INSTANT_RECORD_FIELD_NUMBER:I = 0x65

.field public static final INTERVAL_RECORD_FIELD_NUMBER:I = 0x64

.field public static final LAST_MODIFIED_TIME_FIELD_NUMBER:I = 0x4

.field public static final MANUFACTURER_FIELD_NUMBER:I = 0x7

.field public static final MODEL_FIELD_NUMBER:I = 0x8

.field public static final PACKAGE_NAME_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RECORDING_METHOD_FIELD_NUMBER:I = 0xa

.field public static final UUID_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private clientRecordId_:Ljava/lang/String;

.field private clientRecordVersion_:J

.field private deviceType_:I

.field private lastModifiedTime_:J

.field private manufacturer_:Ljava/lang/String;

.field private model_:Ljava/lang/String;

.field private packageName_:Ljava/lang/String;

.field private recordingMethod_:I

.field private subRecordCase_:I

.field private subRecord_:Ljava/lang/Object;

.field private uuid_:Ljava/lang/String;


# direct methods
.method public static -$$Nest$msetClientRecordId(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 v0, v0, 0x2

    .line 10
    .line 11
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

    .line 12
    .line 13
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->clientRecordId_:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public static -$$Nest$msetClientRecordVersion(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->clientRecordVersion_:J

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetDeviceType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->deviceType_:I

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetInstantRecord(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecord_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x65

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecordCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetIntervalRecord(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecord_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x64

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecordCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetLastModifiedTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->lastModifiedTime_:J

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetManufacturer(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 v0, v0, 0x4

    .line 10
    .line 11
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

    .line 12
    .line 13
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->manufacturer_:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public static -$$Nest$msetModel(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 v0, v0, 0x8

    .line 10
    .line 11
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

    .line 12
    .line 13
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->model_:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public static -$$Nest$msetPackageName(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 v0, v0, 0x1

    .line 10
    .line 11
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

    .line 12
    .line 13
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->packageName_:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public static -$$Nest$msetRecordingMethod(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->recordingMethod_:I

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetUuid(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Ljava/lang/String;)V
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
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->uuid_:Ljava/lang/String;

    .line 8
    .line 9
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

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
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecordCase_:I

    .line 6
    .line 7
    const-string v0, ""

    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->uuid_:Ljava/lang/String;

    .line 10
    .line 11
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->packageName_:Ljava/lang/String;

    .line 12
    .line 13
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->clientRecordId_:Ljava/lang/String;

    .line 14
    .line 15
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->manufacturer_:Ljava/lang/String;

    .line 16
    .line 17
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->model_:Ljava/lang/String;

    .line 18
    .line 19
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 16

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_6c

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2f

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$Builder;

    .line 55
    .line 56
    sget-object p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 57
    .line 58
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 59
    .line 60
    .line 61
    return-object p0

    .line 62
    :cond_3d
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 63
    .line 64
    invoke-direct {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;-><init>()V

    .line 65
    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_43
    const-string v0, "subRecord_"

    .line 69
    .line 70
    const-string v1, "subRecordCase_"

    .line 71
    .line 72
    const-string v2, "bitField0_"

    .line 73
    .line 74
    const-string v3, "uuid_"

    .line 75
    .line 76
    const-string v4, "packageName_"

    .line 77
    .line 78
    const-string v5, "lastModifiedTime_"

    .line 79
    .line 80
    const-string v6, "clientRecordId_"

    .line 81
    .line 82
    const-string v7, "clientRecordVersion_"

    .line 83
    .line 84
    const-string v8, "manufacturer_"

    .line 85
    .line 86
    const-string v9, "model_"

    .line 87
    .line 88
    const-string v10, "deviceType_"

    .line 89
    .line 90
    const-string v11, "recordingMethod_"

    .line 91
    .line 92
    const-class v12, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 93
    .line 94
    const-class v13, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 95
    .line 96
    filled-new-array/range {v0 .. v13}, [Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    const-string p1, "\u0000\u000b\u0001\u0001\u0001e\u000b\u0000\u0000\u0000\u0001\u0208\u0002\u1208\u0000\u0004\u0002\u0005\u1208\u0001\u0006\u0002\u0007\u1208\u0002\u0008\u1208\u0003\t\u0004\n\u0004d<\u0000e<\u0000"

    .line 101
    .line 102
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 103
    .line 104
    invoke-static {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    return-object p0

    .line 109
    :cond_6c
    const/4 p0, 0x1

    .line 110
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    return-object p0
.end method

.method public final getClientRecordId()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->clientRecordId_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getClientRecordVersion()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->clientRecordVersion_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getDeviceType()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->deviceType_:I

    .line 2
    .line 3
    return p0
.end method

.method public final getInstantRecord()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecordCase_:I

    .line 2
    .line 3
    const/16 v1, 0x65

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecord_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getIntervalRecord()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecordCase_:I

    .line 2
    .line 3
    const/16 v1, 0x64

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecord_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getLastModifiedTime()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->lastModifiedTime_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getManufacturer()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->manufacturer_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getModel()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->model_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getPackageName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->packageName_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getRecordingMethod()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->recordingMethod_:I

    .line 2
    .line 3
    return p0
.end method

.method public final getSubRecordCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecordCase_:I

    .line 2
    .line 3
    if-eqz p0, :cond_14

    .line 4
    .line 5
    const/16 v0, 0x64

    .line 6
    .line 7
    if-eq p0, v0, :cond_11

    .line 8
    .line 9
    const/16 v0, 0x65

    .line 10
    .line 11
    if-eq p0, v0, :cond_e

    .line 12
    .line 13
    const/4 p0, 0x0

    .line 14
    return-object p0

    .line 15
    :cond_e
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;->INSTANT_RECORD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_11
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;->INTERVAL_RECORD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_14
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;->SUBRECORD_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 22
    .line 23
    return-object p0
.end method

.method public final getUuid()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->uuid_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final hasClientRecordId()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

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

.method public final hasInstantRecord()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecordCase_:I

    .line 2
    .line 3
    const/16 v0, 0x65

    .line 4
    .line 5
    if-ne p0, v0, :cond_8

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

.method public final hasIntervalRecord()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->subRecordCase_:I

    .line 2
    .line 3
    const/16 v0, 0x64

    .line 4
    .line 5
    if-ne p0, v0, :cond_8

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

.method public final hasManufacturer()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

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

.method public final hasModel()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x8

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

.method public final hasPackageName()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->bitField0_:I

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
