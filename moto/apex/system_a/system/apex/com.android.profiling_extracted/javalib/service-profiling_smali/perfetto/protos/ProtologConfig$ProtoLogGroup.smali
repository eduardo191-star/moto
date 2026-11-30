.class public final Lperfetto/protos/ProtologConfig$ProtoLogGroup;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "ProtologConfig.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final COLLECT_STACKTRACE_FIELD_NUMBER:I = 0x3

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogGroup;

.field public static final GROUP_NAME_FIELD_NUMBER:I = 0x1

.field public static final LOG_FROM_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Lcom/google/protobuf/Parser;


# instance fields
.field private bitField0_:I

.field private collectStacktrace_:Z

.field private groupName_:Ljava/lang/String;

.field private logFrom_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/ProtologConfig$ProtoLogGroup;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/ProtologConfig$ProtoLogGroup;->DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogGroup;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1411
    new-instance v0, Lperfetto/protos/ProtologConfig$ProtoLogGroup;

    invoke-direct {v0}, Lperfetto/protos/ProtologConfig$ProtoLogGroup;-><init>()V

    .line 1414
    sput-object v0, Lperfetto/protos/ProtologConfig$ProtoLogGroup;->DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogGroup;

    .line 1415
    const-class v1, Lperfetto/protos/ProtologConfig$ProtoLogGroup;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 864
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 865
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/ProtologConfig$ProtoLogGroup;->groupName_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 1358
    sget-object p0, Lperfetto/protos/ProtologConfig$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5e

    .line 1404
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 1398
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1383
    :pswitch_19
    sget-object p0, Lperfetto/protos/ProtologConfig$ProtoLogGroup;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1385
    const-class p1, Lperfetto/protos/ProtologConfig$ProtoLogGroup;

    monitor-enter p1

    .line 1386
    :try_start_20
    sget-object p0, Lperfetto/protos/ProtologConfig$ProtoLogGroup;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 1388
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/ProtologConfig$ProtoLogGroup;->DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogGroup;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1391
    sput-object p0, Lperfetto/protos/ProtologConfig$ProtoLogGroup;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 1393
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

    .line 1380
    :pswitch_35
    sget-object p0, Lperfetto/protos/ProtologConfig$ProtoLogGroup;->DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogGroup;

    return-object p0

    .line 1366
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "groupName_"

    const-string p2, "logFrom_"

    .line 1370
    invoke-static {}, Lperfetto/protos/ProtologCommon$ProtoLogLevel;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object p3

    const-string v0, "collectStacktrace_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1373
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u100c\u0001\u0003\u1007\u0002"

    .line 1376
    sget-object p2, Lperfetto/protos/ProtologConfig$ProtoLogGroup;->DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogGroup;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1363
    :pswitch_51
    new-instance p0, Lperfetto/protos/ProtologConfig$ProtoLogGroup$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/ProtologConfig$ProtoLogGroup$Builder;-><init>(Lperfetto/protos/ProtologConfig$ProtoLogGroup$Builder-IA;)V

    return-object p0

    .line 1360
    :pswitch_57
    new-instance p0, Lperfetto/protos/ProtologConfig$ProtoLogGroup;

    invoke-direct {p0}, Lperfetto/protos/ProtologConfig$ProtoLogGroup;-><init>()V

    return-object p0

    nop

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_57
        :pswitch_51
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
