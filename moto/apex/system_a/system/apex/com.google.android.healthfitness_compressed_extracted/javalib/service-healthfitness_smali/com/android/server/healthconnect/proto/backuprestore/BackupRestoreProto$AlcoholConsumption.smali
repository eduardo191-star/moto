.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final ALCOHOL_BY_VOLUME_FIELD_NUMBER:I = 0x4

.field public static final BEVERAGE_TYPE_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

.field public static final NOTES_FIELD_NUMBER:I = 0x5

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SERVING_VOLUME_FIELD_NUMBER:I = 0x3

.field public static final TEMPORAL_TYPE_FIELD_NUMBER:I = 0x1


# instance fields
.field private alcoholByVolume_:D

.field private beverageType_:I

.field private bitField0_:I

.field private notes_:Ljava/lang/String;

.field private servingVolume_:D

.field private temporalType_:I


# direct methods
.method public static -$$Nest$msetAlcoholByVolume(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;D)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->alcoholByVolume_:D

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetBeverageType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->beverageType_:I

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetNotes(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;Ljava/lang/String;)V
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
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

    .line 8
    .line 9
    or-int/lit8 v0, v0, 0x8

    .line 10
    .line 11
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

    .line 12
    .line 13
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->notes_:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public static -$$Nest$msetServingVolume(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;D)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

    .line 6
    .line 7
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->servingVolume_:D

    .line 8
    .line 9
    return-void
.end method

.method public static -$$Nest$msetTemporalType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;I)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

    .line 2
    .line 3
    or-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

    .line 6
    .line 7
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->temporalType_:I

    .line 8
    .line 9
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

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
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->notes_:Ljava/lang/String;

    .line 7
    .line 8
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption$Builder;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2f

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption$Builder;

    .line 55
    .line 56
    sget-object p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 57
    .line 58
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 59
    .line 60
    .line 61
    return-object p0

    .line 62
    :cond_3d
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 63
    .line 64
    invoke-direct {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;-><init>()V

    .line 65
    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_43
    const-string v0, "bitField0_"

    .line 69
    .line 70
    const-string v1, "temporalType_"

    .line 71
    .line 72
    const-string v2, "beverageType_"

    .line 73
    .line 74
    const-string v3, "servingVolume_"

    .line 75
    .line 76
    const-string v4, "alcoholByVolume_"

    .line 77
    .line 78
    const-string v5, "notes_"

    .line 79
    .line 80
    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    const-string p1, "\u0000\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u0004\u0003\u1000\u0001\u0004\u1000\u0002\u0005\u1208\u0003"

    .line 85
    .line 86
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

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

.method public final getAlcoholByVolume()D
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->alcoholByVolume_:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getBeverageType()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->beverageType_:I

    .line 2
    .line 3
    return p0
.end method

.method public final getNotes()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->notes_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getServingVolume()D
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->servingVolume_:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getTemporalType()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->temporalType_:I

    .line 2
    .line 3
    return p0
.end method

.method public final hasAlcoholByVolume()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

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

.method public final hasNotes()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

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

.method public final hasServingVolume()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->bitField0_:I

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
