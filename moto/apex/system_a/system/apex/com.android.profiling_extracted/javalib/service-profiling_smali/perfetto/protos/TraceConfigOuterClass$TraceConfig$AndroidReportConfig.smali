.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final REPORTER_SERVICE_CLASS_FIELD_NUMBER:I = 0x2

.field public static final REPORTER_SERVICE_PACKAGE_FIELD_NUMBER:I = 0x1

.field public static final SKIP_REPORT_FIELD_NUMBER:I = 0x3

.field public static final USE_PIPE_IN_FRAMEWORK_FOR_TESTING_FIELD_NUMBER:I = 0x4


# instance fields
.field private bitField0_:I

.field private reporterServiceClass_:Ljava/lang/String;

.field private reporterServicePackage_:Ljava/lang/String;

.field private skipReport_:Z

.field private usePipeInFrameworkForTesting_:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 12653
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;-><init>()V

    .line 12656
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

    .line 12657
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 11876
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 11877
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;->reporterServicePackage_:Ljava/lang/String;

    .line 11878
    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;->reporterServiceClass_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 12600
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5c

    .line 12646
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 12640
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 12625
    :pswitch_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 12627
    const-class p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

    monitor-enter p1

    .line 12628
    :try_start_20
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 12630
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 12633
    sput-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 12635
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

    .line 12622
    :pswitch_35
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

    return-object p0

    .line 12608
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "reporterServicePackage_"

    const-string p2, "reporterServiceClass_"

    const-string p3, "skipReport_"

    const-string v0, "usePipeInFrameworkForTesting_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 12615
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1008\u0001\u0003\u1007\u0002\u0004\u1007\u0003"

    .line 12618
    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 12605
    :pswitch_4f
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig$Builder-IA;)V

    return-object p0

    .line 12602
    :pswitch_55
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;

    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$AndroidReportConfig;-><init>()V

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
