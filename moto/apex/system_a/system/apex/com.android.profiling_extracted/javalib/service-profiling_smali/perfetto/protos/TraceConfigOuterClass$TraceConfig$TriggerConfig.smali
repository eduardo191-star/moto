.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final TRIGGERS_FIELD_NUMBER:I = 0x2

.field public static final TRIGGER_MODE_FIELD_NUMBER:I = 0x1

.field public static final TRIGGER_TIMEOUT_MS_FIELD_NUMBER:I = 0x3

.field public static final USE_CLONE_SNAPSHOT_IF_AVAILABLE_FIELD_NUMBER:I = 0x5


# instance fields
.field private bitField0_:I

.field private triggerMode_:I

.field private triggerTimeoutMs_:I

.field private triggers_:Lcom/google/protobuf/Internal$ProtobufList;

.field private useCloneSnapshotIfAvailable_:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 8431
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;-><init>()V

    .line 8434
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

    .line 8435
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 6296
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 6297
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;->triggers_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 8376
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_62

    .line 8424
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 8418
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 8403
    :pswitch_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 8405
    const-class p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

    monitor-enter p1

    .line 8406
    :try_start_20
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 8408
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 8411
    sput-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 8413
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

    .line 8400
    :pswitch_35
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

    return-object p0

    .line 8384
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "triggerMode_"

    .line 8387
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig$TriggerMode;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v2

    const-string v3, "triggers_"

    const-class v4, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig$Trigger;

    const-string v5, "triggerTimeoutMs_"

    const-string v6, "useCloneSnapshotIfAvailable_"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 8393
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0005\u0004\u0000\u0001\u0000\u0001\u100c\u0000\u0002\u001b\u0003\u100b\u0002\u0005\u1007\u0001"

    .line 8396
    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 8381
    :pswitch_55
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig$Builder-IA;)V

    return-object p0

    .line 8378
    :pswitch_5b
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;

    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$TriggerConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_5b
        :pswitch_55
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
