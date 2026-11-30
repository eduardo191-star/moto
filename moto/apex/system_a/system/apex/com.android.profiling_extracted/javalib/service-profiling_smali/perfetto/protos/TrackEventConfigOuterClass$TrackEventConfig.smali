.class public final Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TrackEventConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

.field public static final DISABLED_CATEGORIES_FIELD_NUMBER:I = 0x1

.field public static final DISABLED_TAGS_FIELD_NUMBER:I = 0x3

.field public static final DISABLE_INCREMENTAL_TIMESTAMPS_FIELD_NUMBER:I = 0x5

.field public static final ENABLED_CATEGORIES_FIELD_NUMBER:I = 0x2

.field public static final ENABLED_TAGS_FIELD_NUMBER:I = 0x4

.field public static final ENABLE_THREAD_TIME_SAMPLING_FIELD_NUMBER:I = 0x8

.field public static final FILTER_DEBUG_ANNOTATIONS_FIELD_NUMBER:I = 0x7

.field public static final FILTER_DYNAMIC_EVENT_NAMES_FIELD_NUMBER:I = 0x9

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final TIMESTAMP_UNIT_MULTIPLIER_FIELD_NUMBER:I = 0x6


# instance fields
.field private bitField0_:I

.field private disableIncrementalTimestamps_:Z

.field private disabledCategories_:Lcom/google/protobuf/Internal$ProtobufList;

.field private disabledTags_:Lcom/google/protobuf/Internal$ProtobufList;

.field private enableThreadTimeSampling_:Z

.field private enabledCategories_:Lcom/google/protobuf/Internal$ProtobufList;

.field private enabledTags_:Lcom/google/protobuf/Internal$ProtobufList;

.field private filterDebugAnnotations_:Z

.field private filterDynamicEventNames_:Z

.field private timestampUnitMultiplier_:J


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2202
    new-instance v0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

    invoke-direct {v0}, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;-><init>()V

    .line 2205
    sput-object v0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

    .line 2206
    const-class v1, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 343
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 344
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->disabledCategories_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 345
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->enabledCategories_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 346
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->disabledTags_:Lcom/google/protobuf/Internal$ProtobufList;

    .line 347
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->enabledTags_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    .line 2143
    sget-object p0, Lperfetto/protos/TrackEventConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_66

    .line 2195
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 2189
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 2174
    :pswitch_19
    sget-object p0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 2176
    const-class p1, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

    monitor-enter p1

    .line 2177
    :try_start_20
    sget-object p0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 2179
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 2182
    sput-object p0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 2184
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

    .line 2171
    :pswitch_35
    sget-object p0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

    return-object p0

    .line 2151
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "disabledCategories_"

    const-string v2, "enabledCategories_"

    const-string v3, "disabledTags_"

    const-string v4, "enabledTags_"

    const-string v5, "disableIncrementalTimestamps_"

    const-string v6, "timestampUnitMultiplier_"

    const-string v7, "filterDebugAnnotations_"

    const-string v8, "enableThreadTimeSampling_"

    const-string v9, "filterDynamicEventNames_"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/Object;

    move-result-object p0

    .line 2163
    const-string p1, "\u0001\t\u0000\u0001\u0001\t\t\u0000\u0004\u0000\u0001\u001a\u0002\u001a\u0003\u001a\u0004\u001a\u0005\u1007\u0000\u0006\u1003\u0001\u0007\u1007\u0002\u0008\u1007\u0003\t\u1007\u0004"

    .line 2167
    sget-object p2, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2148
    :pswitch_59
    new-instance p0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig$Builder;-><init>(Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig$Builder-IA;)V

    return-object p0

    .line 2145
    :pswitch_5f
    new-instance p0, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;

    invoke-direct {p0}, Lperfetto/protos/TrackEventConfigOuterClass$TrackEventConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_66
    .packed-switch 0x1
        :pswitch_5f
        :pswitch_59
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
