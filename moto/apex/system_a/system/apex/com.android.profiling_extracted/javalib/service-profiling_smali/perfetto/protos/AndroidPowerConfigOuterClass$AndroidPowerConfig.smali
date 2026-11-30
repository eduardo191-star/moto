.class public final Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "AndroidPowerConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final BATTERY_COUNTERS_FIELD_NUMBER:I = 0x2

.field public static final BATTERY_POLL_MS_FIELD_NUMBER:I = 0x1

.field public static final COLLECT_ENERGY_ESTIMATION_BREAKDOWN_FIELD_NUMBER:I = 0x4

.field public static final COLLECT_ENTITY_STATE_RESIDENCY_FIELD_NUMBER:I = 0x5

.field public static final COLLECT_POWER_RAILS_FIELD_NUMBER:I = 0x3

.field private static final DEFAULT_INSTANCE:Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

.field private static volatile PARSER:Lcom/google/protobuf/Parser;

.field private static final batteryCounters_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;


# instance fields
.field private batteryCounters_:Lcom/google/protobuf/Internal$IntList;

.field private batteryPollMs_:I

.field private bitField0_:I

.field private collectEnergyEstimationBreakdown_:Z

.field private collectEntityStateResidency_:Z

.field private collectPowerRails_:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 313
    new-instance v0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig$1;

    invoke-direct {v0}, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig$1;-><init>()V

    sput-object v0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;->batteryCounters_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

    .line 976
    new-instance v0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

    invoke-direct {v0}, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;-><init>()V

    .line 979
    sput-object v0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

    .line 980
    const-class v1, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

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

    iput-object v0, p0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;->batteryCounters_:Lcom/google/protobuf/Internal$IntList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 921
    sget-object p0, Lperfetto/protos/AndroidPowerConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_62

    .line 969
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 963
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 948
    :pswitch_19
    sget-object p0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 950
    const-class p1, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

    monitor-enter p1

    .line 951
    :try_start_20
    sget-object p0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 953
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 956
    sput-object p0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 958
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

    .line 945
    :pswitch_35
    sget-object p0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

    return-object p0

    .line 929
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "batteryPollMs_"

    const-string v2, "batteryCounters_"

    .line 933
    invoke-static {}, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig$BatteryCounters;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    const-string v4, "collectPowerRails_"

    const-string v5, "collectEnergyEstimationBreakdown_"

    const-string v6, "collectEntityStateResidency_"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 938
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0001\u0000\u0001\u100b\u0000\u0002\u001e\u0003\u1007\u0001\u0004\u1007\u0002\u0005\u1007\u0003"

    .line 941
    sget-object p2, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;->DEFAULT_INSTANCE:Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 926
    :pswitch_55
    new-instance p0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig$Builder;-><init>(Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig$Builder-IA;)V

    return-object p0

    .line 923
    :pswitch_5b
    new-instance p0, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;

    invoke-direct {p0}, Lperfetto/protos/AndroidPowerConfigOuterClass$AndroidPowerConfig;-><init>()V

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
