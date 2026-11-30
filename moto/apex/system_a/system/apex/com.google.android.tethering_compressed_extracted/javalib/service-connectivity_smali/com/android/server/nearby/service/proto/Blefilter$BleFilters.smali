.class public final Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

.field public static final FILTER_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private filter_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$maddFilter(Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->addFilter(Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 3599
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    invoke-direct {v0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;-><init>()V

    .line 3602
    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    .line 3603
    const-class v1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 3244
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 3245
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->filter_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addFilter(Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;)V
    .registers 2

    .line 3307
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3308
    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->ensureFilterIsMutable()V

    .line 3309
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->filter_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureFilterIsMutable()V
    .registers 3

    .line 3285
    iget-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->filter_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    .line 3286
    invoke-interface {v0}, Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 3288
    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;)Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->filter_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;
    .registers 1

    .line 3421
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 3550
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_50

    .line 3592
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 3585
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 3570
    :pswitch_13
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 3572
    const-class p1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    monitor-enter p1

    .line 3573
    :try_start_1a
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 3575
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 3578
    sput-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 3580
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

    .line 3567
    :pswitch_2f
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    return-object p0

    .line 3558
    :pswitch_32
    const-string p0, "filter_"

    const-class p1, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 3562
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 3564
    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 3555
    :pswitch_43
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;-><init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V

    return-object p0

    .line 3552
    :pswitch_49
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;-><init>()V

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
