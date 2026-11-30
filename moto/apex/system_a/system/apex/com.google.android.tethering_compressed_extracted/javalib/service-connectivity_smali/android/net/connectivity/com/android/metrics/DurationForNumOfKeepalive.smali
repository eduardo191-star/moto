.class public final Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "DurationForNumOfKeepalive.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

.field public static final KEEPALIVE_ACTIVE_DURATIONS_MSEC_FIELD_NUMBER:I = 0x3

.field public static final KEEPALIVE_REGISTERED_DURATIONS_MSEC_FIELD_NUMBER:I = 0x2

.field public static final NUM_OF_KEEPALIVE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private bitField0_:I

.field private keepaliveActiveDurationsMsec_:I

.field private keepaliveRegisteredDurationsMsec_:I

.field private numOfKeepalive_:I


# direct methods
.method static bridge synthetic -$$Nest$msetKeepaliveActiveDurationsMsec(Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->setKeepaliveActiveDurationsMsec(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetKeepaliveRegisteredDurationsMsec(Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->setKeepaliveRegisteredDurationsMsec(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumOfKeepalive(Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->setNumOfKeepalive(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 482
    new-instance v0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;-><init>()V

    .line 485
    sput-object v0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    .line 486
    const-class v1, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;
    .registers 1

    .line 247
    sget-object v0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;

    return-object v0
.end method

.method private setKeepaliveActiveDurationsMsec(I)V
    .registers 3

    .line 155
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->bitField0_:I

    .line 156
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->keepaliveActiveDurationsMsec_:I

    return-void
.end method

.method private setKeepaliveRegisteredDurationsMsec(I)V
    .registers 3

    .line 105
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->bitField0_:I

    .line 106
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->keepaliveRegisteredDurationsMsec_:I

    return-void
.end method

.method private setNumOfKeepalive(I)V
    .registers 3

    .line 55
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->bitField0_:I

    .line 56
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->numOfKeepalive_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 430
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_54

    .line 475
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 468
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 453
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 455
    const-class p1, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    monitor-enter p1

    .line 456
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 458
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 461
    sput-object p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 463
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

    .line 450
    :pswitch_2f
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    return-object p0

    .line 438
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "numOfKeepalive_"

    const-string p2, "keepaliveRegisteredDurationsMsec_"

    const-string p3, "keepaliveActiveDurationsMsec_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 444
    const-string p1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u1004\u0002"

    .line 447
    sget-object p2, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 435
    :pswitch_47
    new-instance p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive-IA;)V

    return-object p0

    .line 432
    :pswitch_4d
    new-instance p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;-><init>()V

    return-object p0

    nop

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_4d
        :pswitch_47
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getKeepaliveActiveDurationsMsec()I
    .registers 1

    .line 144
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->keepaliveActiveDurationsMsec_:I

    return p0
.end method

.method public getKeepaliveRegisteredDurationsMsec()I
    .registers 1

    .line 94
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->keepaliveRegisteredDurationsMsec_:I

    return p0
.end method

.method public getNumOfKeepalive()I
    .registers 1

    .line 44
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->numOfKeepalive_:I

    return p0
.end method
