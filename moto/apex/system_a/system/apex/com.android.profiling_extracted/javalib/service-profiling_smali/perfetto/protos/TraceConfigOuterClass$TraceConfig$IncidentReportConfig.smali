.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

.field public static final DESTINATION_CLASS_FIELD_NUMBER:I = 0x2

.field public static final DESTINATION_PACKAGE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final PRIVACY_LEVEL_FIELD_NUMBER:I = 0x3

.field public static final SKIP_DROPBOX_FIELD_NUMBER:I = 0x4

.field public static final SKIP_INCIDENTD_FIELD_NUMBER:I = 0x5


# instance fields
.field private bitField0_:I

.field private destinationClass_:Ljava/lang/String;

.field private destinationPackage_:Ljava/lang/String;

.field private privacyLevel_:I

.field private skipDropbox_:Z

.field private skipIncidentd_:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 9790
    new-instance v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

    invoke-direct {v0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;-><init>()V

    .line 9793
    sput-object v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

    .line 9794
    const-class v1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 8998
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 8999
    const-string v0, ""

    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;->destinationPackage_:Ljava/lang/String;

    .line 9000
    iput-object v0, p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;->destinationClass_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 9736
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_5e

    .line 9783
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 9777
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 9762
    :pswitch_19
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 9764
    const-class p1, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

    monitor-enter p1

    .line 9765
    :try_start_20
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 9767
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 9770
    sput-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 9772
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

    .line 9759
    :pswitch_35
    sget-object p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

    return-object p0

    .line 9744
    :pswitch_38
    const-string v0, "bitField0_"

    const-string v1, "destinationPackage_"

    const-string v2, "destinationClass_"

    const-string v3, "privacyLevel_"

    const-string v4, "skipDropbox_"

    const-string v5, "skipIncidentd_"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 9752
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1008\u0001\u0003\u1004\u0002\u0004\u1007\u0004\u0005\u1007\u0003"

    .line 9755
    sget-object p2, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;->DEFAULT_INSTANCE:Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 9741
    :pswitch_51
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig$Builder;-><init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig$Builder-IA;)V

    return-object p0

    .line 9738
    :pswitch_57
    new-instance p0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;

    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$IncidentReportConfig;-><init>()V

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
