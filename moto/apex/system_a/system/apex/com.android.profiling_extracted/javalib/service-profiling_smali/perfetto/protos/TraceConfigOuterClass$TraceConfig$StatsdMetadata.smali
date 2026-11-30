.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final TRIGGERING_ALERT_ID_FIELD_NUMBER:I = 0x1

.field public static final TRIGGERING_CONFIG_ID_FIELD_NUMBER:I = 0x3

.field public static final TRIGGERING_CONFIG_UID_FIELD_NUMBER:I = 0x2

.field public static final TRIGGERING_SUBSCRIPTION_ID_FIELD_NUMBER:I = 0x4


# instance fields
.field private bitField0_:I

.field private triggeringAlertId_:J

.field private triggeringConfigId_:J

.field private triggeringConfigUid_:I

.field private triggeringSubscriptionId_:J


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 5637
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;-><init>()V

    .line 5640
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

    .line 5641
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 5067
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 5584
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5c

    .line 5630
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 5624
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 5609
    :pswitch_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 5611
    const-class p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

    monitor-enter p1

    .line 5612
    :try_start_20
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 5614
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 5617
    sput-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 5619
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

    .line 5606
    :pswitch_35
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

    return-object p0

    .line 5592
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "triggeringAlertId_"

    const-string p2, "triggeringConfigUid_"

    const-string p3, "triggeringConfigId_"

    const-string v0, "triggeringSubscriptionId_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 5599
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001\u1002\u0000\u0002\u1004\u0001\u0003\u1002\u0002\u0004\u1002\u0003"

    .line 5602
    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 5589
    :pswitch_4f
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata$Builder-IA;)V

    return-object p0

    .line 5586
    :pswitch_55
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;

    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$StatsdMetadata;-><init>()V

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
