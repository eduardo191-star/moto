.class public final Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "GpuCounterConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final COUNTER_IDS_FIELD_NUMBER:I = 0x2

.field public static final COUNTER_PERIOD_NS_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

.field public static final FIX_GPU_CLOCK_FIELD_NUMBER:I = 0x4

.field public static final INSTRUMENTED_SAMPLING_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/google/protobuf/Parser;


# instance fields
.field private bitField0_:I

.field private counterIds_:Lcom/google/protobuf/Internal$IntList;

.field private counterPeriodNs_:J

.field private fixGpuClock_:Z

.field private instrumentedSampling_:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;->DEFAULT_INSTANCE:Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 786
    new-instance v0, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

    invoke-direct {v0}, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;-><init>()V

    .line 789
    sput-object v0, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;->DEFAULT_INSTANCE:Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

    .line 790
    const-class v1, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 112
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 113
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;->counterIds_:Lcom/google/protobuf/Internal$IntList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 733
    sget-object p0, Lperfetto/protos/GpuCounterConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5c

    .line 779
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 773
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 758
    :pswitch_19
    sget-object p0, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 760
    const-class p1, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

    monitor-enter p1

    .line 761
    :try_start_20
    sget-object p0, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 763
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;->DEFAULT_INSTANCE:Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 766
    sput-object p0, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 768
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

    .line 755
    :pswitch_35
    sget-object p0, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;->DEFAULT_INSTANCE:Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

    return-object p0

    .line 741
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "counterPeriodNs_"

    const-string p2, "counterIds_"

    const-string p3, "instrumentedSampling_"

    const-string v0, "fixGpuClock_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 748
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0001\u0000\u0001\u1003\u0000\u0002\u001d\u0003\u1007\u0001\u0004\u1007\u0002"

    .line 751
    sget-object p2, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;->DEFAULT_INSTANCE:Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 738
    :pswitch_4f
    new-instance p0, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig$Builder;-><init>(Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig$Builder-IA;)V

    return-object p0

    .line 735
    :pswitch_55
    new-instance p0, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;

    invoke-direct {p0}, Lperfetto/protos/GpuCounterConfigOuterClass$GpuCounterConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_5c
    .packed-switch 0x1
        :pswitch_55
        :pswitch_4f
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
