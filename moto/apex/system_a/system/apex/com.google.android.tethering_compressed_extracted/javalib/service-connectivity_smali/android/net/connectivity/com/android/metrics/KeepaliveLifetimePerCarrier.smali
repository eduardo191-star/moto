.class public final Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "KeepaliveLifetimePerCarrier.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

.field public static final KEEPALIVE_LIFETIME_FOR_CARRIER_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private keepaliveLifetimeForCarrier_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$maddKeepaliveLifetimeForCarrier(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->addKeepaliveLifetimeForCarrier(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 480
    new-instance v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;-><init>()V

    .line 483
    sput-object v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    .line 484
    const-class v1, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 25
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 26
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->keepaliveLifetimeForCarrier_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addKeepaliveLifetimeForCarrier(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;)V
    .registers 2

    .line 116
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 117
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->ensureKeepaliveLifetimeForCarrierIsMutable()V

    .line 118
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->keepaliveLifetimeForCarrier_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureKeepaliveLifetimeForCarrierIsMutable()V
    .registers 3

    .line 86
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->keepaliveLifetimeForCarrier_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    .line 87
    invoke-interface {v0}, Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 89
    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;)Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->keepaliveLifetimeForCarrier_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static getDefaultInstance()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;
    .registers 1

    .line 489
    sget-object v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    return-object v0
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;
    .registers 1

    .line 246
    sget-object v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 431
    sget-object p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_50

    .line 473
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 466
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 451
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 453
    const-class p1, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    monitor-enter p1

    .line 454
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 456
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 459
    sput-object p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 461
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

    .line 448
    :pswitch_2f
    sget-object p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    return-object p0

    .line 439
    :pswitch_32
    const-string p0, "keepaliveLifetimeForCarrier_"

    const-class p1, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 443
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 445
    sget-object p2, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 436
    :pswitch_43
    new-instance p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier-IA;)V

    return-object p0

    .line 433
    :pswitch_49
    new-instance p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;-><init>()V

    return-object p0

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_49
        :pswitch_43
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getKeepaliveLifetimeForCarrierList()Ljava/util/List;
    .registers 1

    .line 39
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->keepaliveLifetimeForCarrier_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method
