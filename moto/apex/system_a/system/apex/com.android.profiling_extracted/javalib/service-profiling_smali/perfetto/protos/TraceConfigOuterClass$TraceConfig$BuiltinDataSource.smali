.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

.field public static final DISABLE_CHUNK_USAGE_HISTOGRAMS_FIELD_NUMBER:I = 0x8

.field public static final DISABLE_CLOCK_SNAPSHOTTING_FIELD_NUMBER:I = 0x1

.field public static final DISABLE_SERVICE_EVENTS_FIELD_NUMBER:I = 0x4

.field public static final DISABLE_SYSTEM_INFO_FIELD_NUMBER:I = 0x3

.field public static final DISABLE_TRACE_CONFIG_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PREFER_SUSPEND_CLOCK_FOR_SNAPSHOT_FIELD_NUMBER:I = 0x7

.field public static final PRIMARY_TRACE_CLOCK_FIELD_NUMBER:I = 0x5

.field public static final SNAPSHOT_INTERVAL_MS_FIELD_NUMBER:I = 0x6


# instance fields
.field private bitField0_:I

.field private disableChunkUsageHistograms_:Z

.field private disableClockSnapshotting_:Z

.field private disableServiceEvents_:Z

.field private disableSystemInfo_:Z

.field private disableTraceConfig_:Z

.field private preferSuspendClockForSnapshot_:Z

.field private primaryTraceClock_:I

.field private snapshotIntervalMs_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 4287
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;-><init>()V

    .line 4290
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

    .line 4291
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 3150
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    .line 4228
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_68

    .line 4280
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 4274
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 4259
    :pswitch_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 4261
    const-class p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

    monitor-enter p1

    .line 4262
    :try_start_20
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 4264
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 4267
    sput-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 4269
    :cond_30
    :goto_30
    monitor-exit p1

    goto :goto_34

    :goto_32
    monitor-exit p1
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_2e

    throw p0

    :cond_34
    :goto_34
    return-object p0

    .line 4256
    :pswitch_35
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

    return-object p0

    .line 4236
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "disableClockSnapshotting_"

    const-string v2, "disableTraceConfig_"

    const-string v3, "disableSystemInfo_"

    const-string v4, "disableServiceEvents_"

    const-string v5, "primaryTraceClock_"

    .line 4243
    invoke-static {}, Lperfetto/protos/BuiltinClockOuterClass$BuiltinClock;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v6

    const-string v7, "snapshotIntervalMs_"

    const-string v8, "preferSuspendClockForSnapshot_"

    const-string v9, "disableChunkUsageHistograms_"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/Object;

    move-result-object p0

    .line 4248
    const-string p1, "\u0001\u0008\u0000\u0001\u0001\u0008\u0008\u0000\u0000\u0000\u0001\u1007\u0000\u0002\u1007\u0001\u0003\u1007\u0002\u0004\u1007\u0003\u0005\u100c\u0004\u0006\u100b\u0005\u0007\u1007\u0006\u0008\u1007\u0007"

    .line 4252
    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 4233
    :pswitch_5b
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource$Builder-IA;)V

    return-object p0

    .line 4230
    :pswitch_61
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;

    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$BuiltinDataSource;-><init>()V

    return-object p0

    nop

    :pswitch_data_68
    .packed-switch 0x1
        :pswitch_61
        :pswitch_5b
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
