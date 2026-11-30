.class public final Lperfetto/protos/ProtologConfig$ProtoLogConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "ProtologConfig.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogConfig;

.field public static final GROUP_OVERRIDES_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final TRACING_MODE_FIELD_NUMBER:I = 0x2


# instance fields
.field private bitField0_:I

.field private groupOverrides_:Lcom/google/protobuf/Internal$ProtobufList;

.field private tracingMode_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/ProtologConfig$ProtoLogConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 760
    new-instance v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig;

    invoke-direct {v0}, Lperfetto/protos/ProtologConfig$ProtoLogConfig;-><init>()V

    .line 763
    sput-object v0, Lperfetto/protos/ProtologConfig$ProtoLogConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogConfig;

    .line 764
    const-class v1, Lperfetto/protos/ProtologConfig$ProtoLogConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 77
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 78
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig;->groupOverrides_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 707
    sget-object p0, Lperfetto/protos/ProtologConfig$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5e

    .line 753
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 747
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 732
    :pswitch_19
    sget-object p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 734
    const-class p1, Lperfetto/protos/ProtologConfig$ProtoLogConfig;

    monitor-enter p1

    .line 735
    :try_start_20
    sget-object p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 737
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/ProtologConfig$ProtoLogConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 740
    sput-object p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 742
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

    .line 729
    :pswitch_35
    sget-object p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogConfig;

    return-object p0

    .line 715
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "groupOverrides_"

    const-class p2, Lperfetto/protos/ProtologConfig$ProtoLogGroup;

    const-string p3, "tracingMode_"

    .line 720
    invoke-static {}, Lperfetto/protos/ProtologConfig$ProtoLogConfig$TracingMode;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v0

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 722
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u001b\u0002\u100c\u0000"

    .line 725
    sget-object p2, Lperfetto/protos/ProtologConfig$ProtoLogConfig;->DEFAULT_INSTANCE:Lperfetto/protos/ProtologConfig$ProtoLogConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 712
    :pswitch_51
    new-instance p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/ProtologConfig$ProtoLogConfig$Builder;-><init>(Lperfetto/protos/ProtologConfig$ProtoLogConfig$Builder-IA;)V

    return-object p0

    .line 709
    :pswitch_57
    new-instance p0, Lperfetto/protos/ProtologConfig$ProtoLogConfig;

    invoke-direct {p0}, Lperfetto/protos/ProtologConfig$ProtoLogConfig;-><init>()V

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
