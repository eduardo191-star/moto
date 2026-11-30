.class public final Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "ConnectionDurationForTransports.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

.field public static final DURATION_SEC_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final TRANSPORT_TYPES_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private durationSec_:I

.field private transportTypes_:I


# direct methods
.method static bridge synthetic -$$Nest$msetDurationSec(Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->setDurationSec(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTransportTypes(Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->setTransportTypes(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 395
    new-instance v0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;-><init>()V

    .line 398
    sput-object v0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    .line 399
    const-class v1, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$Builder;
    .registers 1

    .line 205
    sget-object v0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$Builder;

    return-object v0
.end method

.method private setDurationSec(I)V
    .registers 3

    .line 113
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->bitField0_:I

    .line 114
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->durationSec_:I

    return-void
.end method

.method private setTransportTypes(I)V
    .registers 3

    .line 63
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->bitField0_:I

    .line 64
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->transportTypes_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 344
    sget-object p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_52

    .line 388
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 381
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 366
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 368
    const-class p1, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    monitor-enter p1

    .line 369
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 371
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 374
    sput-object p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 376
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

    .line 363
    :pswitch_2f
    sget-object p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    return-object p0

    .line 352
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "transportTypes_"

    const-string p2, "durationSec_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 357
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1004\u0001"

    .line 360
    sget-object p2, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 349
    :pswitch_45
    new-instance p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports-IA;)V

    return-object p0

    .line 346
    :pswitch_4b
    new-instance p0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;-><init>()V

    return-object p0

    nop

    :pswitch_data_52
    .packed-switch 0x1
        :pswitch_4b
        :pswitch_45
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method
