.class public final Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "PerfEventsOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final COUNTER_FIELD_NUMBER:I = 0x4

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

.field public static final FREQUENCY_FIELD_NUMBER:I = 0x2

.field public static final NAME_FIELD_NUMBER:I = 0xa

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PERIOD_FIELD_NUMBER:I = 0x1

.field public static final RAW_EVENT_FIELD_NUMBER:I = 0x5

.field public static final TIMESTAMP_CLOCK_FIELD_NUMBER:I = 0xb

.field public static final TRACEPOINT_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private eventCase_:I

.field private event_:Ljava/lang/Object;

.field private intervalCase_:I

.field private interval_:Ljava/lang/Object;

.field private name_:Ljava/lang/String;

.field private timestampClock_:I


# direct methods
.method static bridge synthetic -$$Nest$msetCounter(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Counter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->setCounter(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Counter;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFrequency(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->setFrequency(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTimestampClock(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->setTimestampClock(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1878
    new-instance v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    invoke-direct {v0}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;-><init>()V

    .line 1881
    sput-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    .line 1882
    const-class v1, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 738
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 v0, 0x0

    .line 742
    iput v0, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->intervalCase_:I

    .line 785
    iput v0, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->eventCase_:I

    .line 739
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->name_:Ljava/lang/String;

    return-void
.end method

.method public static newBuilder()Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;
    .registers 1

    .line 1337
    sget-object v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;

    return-object v0
.end method

.method private setCounter(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Counter;)V
    .registers 2

    .line 992
    invoke-virtual {p1}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Counter;->getNumber()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->event_:Ljava/lang/Object;

    const/4 p1, 0x4

    .line 993
    iput p1, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->eventCase_:I

    return-void
.end method

.method private setFrequency(J)V
    .registers 4

    const/4 v0, 0x2

    .line 882
    iput v0, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->intervalCase_:I

    .line 883
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->interval_:Ljava/lang/Object;

    return-void
.end method

.method private setTimestampClock(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;)V
    .registers 2

    .line 1153
    invoke-virtual {p1}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->getNumber()I

    move-result p1

    iput p1, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->timestampClock_:I

    .line 1154
    iget p1, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->bitField0_:I

    or-int/lit8 p1, p1, 0x20

    iput p1, p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    .line 1818
    sget-object p0, Lperfetto/protos/PerfEventsOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_6c

    .line 1871
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 1865
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1850
    :pswitch_19
    sget-object p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1852
    const-class p1, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    monitor-enter p1

    .line 1853
    :try_start_20
    sget-object p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 1855
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 1858
    sput-object p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 1860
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

    .line 1847
    :pswitch_35
    sget-object p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    return-object p0

    .line 1826
    :pswitch_38
    const-string v0, "interval_"

    const-string v1, "intervalCase_"

    const-string v2, "event_"

    const-string v3, "eventCase_"

    const-string v4, "bitField0_"

    const-class v5, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Tracepoint;

    .line 1833
    invoke-static {}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Counter;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v6

    const-class v7, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$RawEvent;

    const-string v8, "name_"

    const-string v9, "timestampClock_"

    .line 1837
    invoke-static {}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$PerfClock;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v10

    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    move-result-object p0

    .line 1839
    const-string p1, "\u0001\u0007\u0002\u0001\u0001\u000b\u0007\u0000\u0000\u0000\u0001\u1036\u0000\u0002\u1036\u0000\u0003\u103c\u0001\u0004\u103f\u0001\u0005\u103c\u0001\n\u1008\u0006\u000b\u100c\u0005"

    .line 1843
    sget-object p2, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;->DEFAULT_INSTANCE:Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1823
    :pswitch_5f
    new-instance p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder;-><init>(Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase$Builder-IA;)V

    return-object p0

    .line 1820
    :pswitch_65
    new-instance p0, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;

    invoke-direct {p0}, Lperfetto/protos/PerfEventsOuterClass$PerfEvents$Timebase;-><init>()V

    return-object p0

    nop

    :pswitch_data_6c
    .packed-switch 0x1
        :pswitch_65
        :pswitch_5f
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
