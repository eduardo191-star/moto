.class public final Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "AndroidLogConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

.field public static final FILTER_TAGS_FIELD_NUMBER:I = 0x4

.field public static final LOG_IDS_FIELD_NUMBER:I = 0x1

.field public static final MIN_PRIO_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/google/protobuf/Parser;

.field private static final logIds_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;


# instance fields
.field private bitField0_:I

.field private filterTags_:Lcom/google/protobuf/Internal$ProtobufList;

.field private logIds_:Lcom/google/protobuf/Internal$IntList;

.field private minPrio_:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 112
    new-instance v0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig$1;

    invoke-direct {v0}, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig$1;-><init>()V

    sput-object v0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->logIds_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

    .line 793
    new-instance v0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

    invoke-direct {v0}, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;-><init>()V

    .line 796
    sput-object v0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

    .line 797
    const-class v1, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 104
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 105
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->logIds_:Lcom/google/protobuf/Internal$IntList;

    .line 106
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->filterTags_:Lcom/google/protobuf/Internal$ProtobufList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 739
    sget-object p0, Lperfetto/protos/AndroidLogConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_62

    .line 786
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 780
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 765
    :pswitch_19
    sget-object p0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 767
    const-class p1, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

    monitor-enter p1

    .line 768
    :try_start_20
    sget-object p0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 770
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 773
    sput-object p0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 775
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

    .line 762
    :pswitch_35
    sget-object p0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

    return-object p0

    .line 747
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "logIds_"

    .line 750
    invoke-static {}, Lperfetto/protos/AndroidLogConstants$AndroidLogId;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v2

    const-string v3, "minPrio_"

    .line 752
    invoke-static {}, Lperfetto/protos/AndroidLogConstants$AndroidLogPriority;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v4

    const-string v5, "filterTags_"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 755
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0004\u0003\u0000\u0002\u0000\u0001\u001e\u0003\u100c\u0000\u0004\u001a"

    .line 758
    sget-object p2, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 744
    :pswitch_55
    new-instance p0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig$Builder;-><init>(Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig$Builder-IA;)V

    return-object p0

    .line 741
    :pswitch_5b
    new-instance p0, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;

    invoke-direct {p0}, Lperfetto/protos/AndroidLogConfigOuterClass$AndroidLogConfig;-><init>()V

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
