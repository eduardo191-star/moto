.class public final Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "SurfaceflingerLayersConfig.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

.field public static final MODE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null

.field public static final TRACE_FLAGS_FIELD_NUMBER:I = 0x2

.field private static final traceFlags_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;


# instance fields
.field private bitField0_:I

.field private mode_:I

.field private traceFlags_:Lcom/google/protobuf/Internal$IntList;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;
    .registers 1

    .line 0
    sget-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 396
    new-instance v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$1;

    invoke-direct {v0}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$1;-><init>()V

    sput-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;->traceFlags_converter_:Lcom/google/protobuf/Internal$ListAdapter$Converter;

    .line 739
    new-instance v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

    invoke-direct {v0}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;-><init>()V

    .line 742
    sput-object v0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

    .line 743
    const-class v1, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 55
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 56
    invoke-static {}, Lcom/google/protobuf/GeneratedMessageLite;->emptyIntList()Lcom/google/protobuf/Internal$IntList;

    move-result-object v0

    iput-object v0, p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;->traceFlags_:Lcom/google/protobuf/Internal$IntList;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 686
    sget-object p0, Lperfetto/protos/SurfaceflingerLayersConfig$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_60

    .line 732
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 726
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 711
    :pswitch_19
    sget-object p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 713
    const-class p1, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

    monitor-enter p1

    .line 714
    :try_start_20
    sget-object p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p0, :cond_30

    .line 716
    new-instance p0, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

    invoke-direct {p0, p2}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 719
    sput-object p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;->PARSER:Lcom/google/protobuf/Parser;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 721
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

    .line 708
    :pswitch_35
    sget-object p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

    return-object p0

    .line 694
    :pswitch_38
    const-string p0, "bitField0_"

    const-string p1, "mode_"

    .line 697
    invoke-static {}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Mode;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object p2

    const-string p3, "traceFlags_"

    .line 699
    invoke-static {}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$TraceFlag;->internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v0

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 701
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u100c\u0000\u0002\u001e"

    .line 704
    sget-object p2, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;->DEFAULT_INSTANCE:Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

    invoke-static {p2, p1, p0}, Lcom/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 691
    :pswitch_53
    new-instance p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Builder;

    invoke-direct {p0, p1}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Builder;-><init>(Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig$Builder-IA;)V

    return-object p0

    .line 688
    :pswitch_59
    new-instance p0, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;

    invoke-direct {p0}, Lperfetto/protos/SurfaceflingerLayersConfig$SurfaceFlingerLayersConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_60
    .packed-switch 0x1
        :pswitch_59
        :pswitch_53
        :pswitch_38
        :pswitch_35
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method
