.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

.field public static final END_TIME_MILLIS_FIELD_NUMBER:I = 0x2

.field public static final NETWORKS_FIELD_NUMBER:I = 0x3

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final START_TIME_MILLIS_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private endTimeMillis_:J

.field private networks_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

.field private startTimeMillis_:J


# direct methods
.method static bridge synthetic -$$Nest$maddNetworks(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->addNetworks(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1143
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;-><init>()V

    .line 1146
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    .line 1147
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 487
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 488
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->networks_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addNetworks(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;)V
    .registers 2

    .line 679
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 680
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->ensureNetworksIsMutable()V

    .line 681
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->networks_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureNetworksIsMutable()V
    .registers 3

    .line 649
    iget-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->networks_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    .line 650
    invoke-interface {v0}, Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 652
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;)Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->networks_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList$Builder;
    .registers 1

    .line 809
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList$Builder;

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 1090
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 1136
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 1129
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 1114
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 1116
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    monitor-enter p1

    .line 1117
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 1119
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 1122
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 1124
    :cond_2a
    :goto_2a
    monitor-exit p1

    return-object p0

    :goto_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_28

    throw p0

    :cond_2e
    return-object p0

    .line 1111
    :pswitch_2f
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    return-object p0

    .line 1098
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "startTimeMillis_"

    const-string p2, "endTimeMillis_"

    const-string p3, "networks_"

    const-class v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1105
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0001\u0000\u0001\u1002\u0000\u0002\u1002\u0001\u0003\u001b"

    .line 1108
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1095
    :pswitch_49
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 1092
    :pswitch_4f
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;-><init>()V

    return-object p0

    nop

    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_4f
        :pswitch_49
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method
