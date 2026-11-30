.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final APP_INFO_FIELD_NUMBER:I = 0x9

.field public static final AUTO_DELETE_FREQUENCY_IN_DAYS_FIELD_NUMBER:I = 0xa

.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

.field public static final DISTANCE_UNIT_SETTING_FIELD_NUMBER:I = 0x8

.field public static final ENERGY_UNIT_SETTING_FIELD_NUMBER:I = 0x4

.field public static final HEIGHT_UNIT_SETTING_FIELD_NUMBER:I = 0x6

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PRIORITY_LIST_FIELD_NUMBER:I = 0x1

.field public static final TEMPERATURE_UNIT_SETTING_FIELD_NUMBER:I = 0x5

.field public static final WEIGHT_UNIT_SETTING_FIELD_NUMBER:I = 0x7


# instance fields
.field private appInfo_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite<",
            "Ljava/lang/String;",
            "Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;",
            ">;"
        }
    .end annotation
.end field

.field private autoDeleteFrequencyInDays_:Ljava/lang/String;

.field private bitField0_:I

.field private distanceUnitSetting_:I

.field private energyUnitSetting_:I

.field private heightUnitSetting_:I

.field private priorityList_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityList;",
            ">;"
        }
    .end annotation
.end field

.field private temperatureUnitSetting_:I

.field private weightUnitSetting_:I


# direct methods
.method public static -$$Nest$mgetMutableAppInfoMap(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;)Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->appInfo_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->isMutable()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_10

    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->appInfo_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->appInfo_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->appInfo_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 18
    .line 19
    return-object p0
.end method

.method public static -$$Nest$mgetMutablePriorityListMap(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;)Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->priorityList_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->isMutable()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_10

    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->priorityList_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->priorityList_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 16
    .line 17
    :cond_10
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->priorityList_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 18
    .line 19
    return-object p0
.end method

.method public static -$$Nest$msetAutoDeleteFrequencyInDays(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x1

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->autoDeleteFrequencyInDays_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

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
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->EMPTY_MAP_FIELD:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->priorityList_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->appInfo_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 9
    .line 10
    const-string v0, ""

    .line 11
    .line 12
    iput-object v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->autoDeleteFrequencyInDays_:Ljava/lang/String;

    .line 13
    .line 14
    return-void
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method public static parseFrom([B)Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;
    .registers 2

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 2
    .line 3
    invoke-static {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;[B)Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 8
    .line 9
    return-object p0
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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_2f

    .line 25
    .line 26
    const-class p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 52
    .line 53
    return-object p0

    .line 54
    :cond_35
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$Builder;

    .line 55
    .line 56
    sget-object p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 57
    .line 58
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 59
    .line 60
    .line 61
    return-object p0

    .line 62
    :cond_3d
    new-instance p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 63
    .line 64
    invoke-direct {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;-><init>()V

    .line 65
    .line 66
    .line 67
    return-object p0

    .line 68
    :cond_43
    const-string v0, "bitField0_"

    .line 69
    .line 70
    const-string v1, "priorityList_"

    .line 71
    .line 72
    sget-object v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$PriorityListDefaultEntryHolder;->defaultEntry:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 73
    .line 74
    const-string v3, "energyUnitSetting_"

    .line 75
    .line 76
    const-string v4, "temperatureUnitSetting_"

    .line 77
    .line 78
    const-string v5, "heightUnitSetting_"

    .line 79
    .line 80
    const-string v6, "weightUnitSetting_"

    .line 81
    .line 82
    const-string v7, "distanceUnitSetting_"

    .line 83
    .line 84
    const-string v8, "appInfo_"

    .line 85
    .line 86
    sget-object v9, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfoDefaultEntryHolder;->defaultEntry:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 87
    .line 88
    const-string v10, "autoDeleteFrequencyInDays_"

    .line 89
    .line 90
    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    const-string p1, "\u0000\u0008\u0000\u0001\u0001\n\u0008\u0002\u0000\u0000\u00012\u0004\u000c\u0005\u000c\u0006\u000c\u0007\u000c\u0008\u000c\t2\n\u1208\u0000"

    .line 95
    .line 96
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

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

.method public final getAppInfoMap()Ljava/util/Map;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->appInfo_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final getAutoDeleteFrequencyInDays()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->autoDeleteFrequencyInDays_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getPriorityListMap()Ljava/util/Map;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->priorityList_:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final hasAutoDeleteFrequencyInDays()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->bitField0_:I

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
