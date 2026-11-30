.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

.field public static final NOTES_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final STAGE_FIELD_NUMBER:I = 0x3

.field public static final TITLE_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private notes_:Ljava/lang/String;

.field private stage_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private title_:Ljava/lang/String;


# direct methods
.method public static -$$Nest$maddAllStage(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;Ljava/lang/Iterable;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->stage_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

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
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->stage_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    :cond_15
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->stage_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 23
    .line 24
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->addAll(Ljava/lang/Iterable;Ljava/util/List;)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public static -$$Nest$msetNotes(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;Ljava/lang/String;)V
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
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 v0, v0, 0x1

    .line 10
    .line 11
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->bitField0_:I

    .line 12
    .line 13
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->notes_:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public static -$$Nest$msetTitle(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;Ljava/lang/String;)V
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
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 v0, v0, 0x2

    .line 10
    .line 11
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->bitField0_:I

    .line 12
    .line 13
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->title_:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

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
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->notes_:Ljava/lang/String;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->title_:Ljava/lang/String;

    .line 9
    .line 10
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/healthconnect/jarjar/protobuf/ProtobufArrayList;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->stage_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 13
    .line 14
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_59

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2e

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_34
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$Builder;

    .line 54
    .line 55
    sget-object p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 56
    .line 57
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 58
    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_3c
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 62
    .line 63
    invoke-direct {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;-><init>()V

    .line 64
    .line 65
    .line 66
    return-object p0

    .line 67
    :cond_42
    const-string p0, "bitField0_"

    .line 68
    .line 69
    const-string p1, "notes_"

    .line 70
    .line 71
    const-string v0, "title_"

    .line 72
    .line 73
    const-string v1, "stage_"

    .line 74
    .line 75
    const-class v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;

    .line 76
    .line 77
    filled-new-array {p0, p1, v0, v1, v2}, [Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    const-string p1, "\u0000\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0001\u0000\u0001\u1208\u0000\u0002\u1208\u0001\u0003\u001b"

    .line 82
    .line 83
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 84
    .line 85
    invoke-static {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    return-object p0

    .line 90
    :cond_59
    const/4 p0, 0x1

    .line 91
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    return-object p0
.end method

.method public final getNotes()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->notes_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getStageCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->stage_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final getStageList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->stage_:Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->title_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final hasNotes()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->bitField0_:I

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

.method public final hasTitle()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->bitField0_:I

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
