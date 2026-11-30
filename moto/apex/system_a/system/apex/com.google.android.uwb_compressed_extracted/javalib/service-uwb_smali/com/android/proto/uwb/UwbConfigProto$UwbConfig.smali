.class public final Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;
.super Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;
.source "UwbConfigProto.java"

# interfaces
.implements Lcom/android/x/uwb/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

.field private static volatile PARSER:Lcom/android/x/uwb/com/google/protobuf/Parser; = null

.field public static final SERVICE_CONFIG_FIELD_NUMBER:I = 0x2

.field public static final VERSION_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private memoizedIsInitialized:B

.field private serviceConfig_:Lcom/android/x/uwb/com/google/protobuf/Internal$ProtobufList;

.field private version_:I


# direct methods
.method static bridge synthetic -$$Nest$maddServiceConfig(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->addServiceConfig(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetVersion(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->setVersion(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1430
    new-instance v0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    invoke-direct {v0}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;-><init>()V

    .line 1433
    sput-object v0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    .line 1434
    const-class v1, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    invoke-static {v1, v0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 999
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;-><init>()V

    const/4 v0, 0x2

    .line 1371
    iput-byte v0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->memoizedIsInitialized:B

    .line 1000
    invoke-static {}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/x/uwb/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->serviceConfig_:Lcom/android/x/uwb/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addServiceConfig(Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;)V
    .registers 2

    .line 1097
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1098
    invoke-direct {p0}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->ensureServiceConfigIsMutable()V

    .line 1099
    iget-object p0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->serviceConfig_:Lcom/android/x/uwb/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureServiceConfigIsMutable()V
    .registers 3

    .line 1075
    iget-object v0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->serviceConfig_:Lcom/android/x/uwb/com/google/protobuf/Internal$ProtobufList;

    .line 1076
    invoke-interface {v0}, Lcom/android/x/uwb/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 1078
    invoke-static {v0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/x/uwb/com/google/protobuf/Internal$ProtobufList;)Lcom/android/x/uwb/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->serviceConfig_:Lcom/android/x/uwb/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;
    .registers 1

    .line 1211
    sget-object v0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;

    return-object v0
.end method

.method public static parseFrom([B)Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;
    .registers 2

    .line 1162
    sget-object v0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    invoke-static {v0, p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;[B)Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    return-object p0
.end method

.method private setVersion(I)V
    .registers 3

    .line 1026
    iget v0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->bitField0_:I

    .line 1027
    iput p1, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->version_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1377
    sget-object p3, Lcom/android/proto/uwb/UwbConfigProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, p3, p1

    const/4 p3, 0x0

    packed-switch p1, :pswitch_data_5e

    .line 1423
    throw p3

    :pswitch_d
    if-nez p2, :cond_11

    const/4 p1, 0x0

    goto :goto_12

    :cond_11
    const/4 p1, 0x1

    :goto_12
    int-to-byte p1, p1

    .line 1418
    iput-byte p1, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->memoizedIsInitialized:B

    return-object p3

    .line 1415
    :pswitch_16
    iget-byte p0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->memoizedIsInitialized:B

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1400
    :pswitch_1d
    sget-object p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->PARSER:Lcom/android/x/uwb/com/google/protobuf/Parser;

    if-nez p0, :cond_38

    .line 1402
    const-class p1, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    monitor-enter p1

    .line 1403
    :try_start_24
    sget-object p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->PARSER:Lcom/android/x/uwb/com/google/protobuf/Parser;

    if-nez p0, :cond_34

    .line 1405
    new-instance p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    invoke-direct {p0, p2}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;)V

    .line 1408
    sput-object p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->PARSER:Lcom/android/x/uwb/com/google/protobuf/Parser;

    goto :goto_34

    :catchall_32
    move-exception p0

    goto :goto_36

    .line 1410
    :cond_34
    :goto_34
    monitor-exit p1

    return-object p0

    :goto_36
    monitor-exit p1
    :try_end_37
    .catchall {:try_start_24 .. :try_end_37} :catchall_32

    throw p0

    :cond_38
    return-object p0

    .line 1397
    :pswitch_39
    sget-object p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    return-object p0

    .line 1385
    :pswitch_3c
    const-string p0, "bitField0_"

    const-string p1, "version_"

    const-string p2, "serviceConfig_"

    const-class p3, Lcom/android/proto/uwb/UwbConfigProto$ServiceConfig;

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 1391
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0001\u0002\u0001\u1504\u0000\u0002\u041b"

    .line 1394
    sget-object p2, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->DEFAULT_INSTANCE:Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    invoke-static {p2, p1, p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/x/uwb/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1382
    :pswitch_51
    new-instance p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;

    invoke-direct {p0, p3}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;-><init>(Lcom/android/proto/uwb/UwbConfigProto-IA;)V

    return-object p0

    .line 1379
    :pswitch_57
    new-instance p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    invoke-direct {p0}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;-><init>()V

    return-object p0

    nop

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_57
        :pswitch_51
        :pswitch_3c
        :pswitch_39
        :pswitch_1d
        :pswitch_16
        :pswitch_d
    .end packed-switch
.end method

.method public getServiceConfigList()Ljava/util/List;
    .registers 1

    .line 1044
    iget-object p0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->serviceConfig_:Lcom/android/x/uwb/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getVersion()I
    .registers 1

    .line 1019
    iget p0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->version_:I

    return p0
.end method

.method public hasVersion()Z
    .registers 2

    .line 1011
    iget p0, p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method
