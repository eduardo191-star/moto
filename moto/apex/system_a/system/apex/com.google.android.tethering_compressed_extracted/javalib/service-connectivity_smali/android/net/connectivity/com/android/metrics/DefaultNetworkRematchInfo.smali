.class public final Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "DefaultNetworkRematchInfo.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

.field public static final NEW_NETWORK_FIELD_NUMBER:I = 0x2

.field public static final OLD_NETWORK_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final TIME_DURATION_ON_OLD_NETWORK_SEC_FIELD_NUMBER:I = 0x3

.field public static final UID_RANGES_FIELD_NUMBER:I = 0x4


# instance fields
.field private bitField0_:I

.field private newNetwork_:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

.field private oldNetwork_:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

.field private timeDurationOnOldNetworkSec_:I

.field private uidRanges_:Landroid/net/connectivity/com/android/metrics/UidRanges;


# direct methods
.method static bridge synthetic -$$Nest$msetNewNetwork(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;Landroid/net/connectivity/com/android/metrics/NetworkDescription;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->setNewNetwork(Landroid/net/connectivity/com/android/metrics/NetworkDescription;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetOldNetwork(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;Landroid/net/connectivity/com/android/metrics/NetworkDescription;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->setOldNetwork(Landroid/net/connectivity/com/android/metrics/NetworkDescription;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTimeDurationOnOldNetworkSec(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->setTimeDurationOnOldNetworkSec(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUidRanges(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;Landroid/net/connectivity/com/android/metrics/UidRanges;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->setUidRanges(Landroid/net/connectivity/com/android/metrics/UidRanges;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 696
    new-instance v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;-><init>()V

    .line 699
    sput-object v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    .line 700
    const-class v1, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;
    .registers 1

    .line 351
    sget-object v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;

    return-object v0
.end method

.method private setNewNetwork(Landroid/net/connectivity/com/android/metrics/NetworkDescription;)V
    .registers 2

    .line 121
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 122
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->newNetwork_:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    .line 123
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->bitField0_:I

    return-void
.end method

.method private setOldNetwork(Landroid/net/connectivity/com/android/metrics/NetworkDescription;)V
    .registers 2

    .line 53
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->oldNetwork_:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    .line 55
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->bitField0_:I

    return-void
.end method

.method private setTimeDurationOnOldNetworkSec(I)V
    .registers 3

    .line 191
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->bitField0_:I

    .line 192
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->timeDurationOnOldNetworkSec_:I

    return-void
.end method

.method private setUidRanges(Landroid/net/connectivity/com/android/metrics/UidRanges;)V
    .registers 2

    .line 239
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 240
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->uidRanges_:Landroid/net/connectivity/com/android/metrics/UidRanges;

    .line 241
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->bitField0_:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 643
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 689
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 682
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 667
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 669
    const-class p1, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    monitor-enter p1

    .line 670
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 672
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 675
    sput-object p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 677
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

    .line 664
    :pswitch_2f
    sget-object p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    return-object p0

    .line 651
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "oldNetwork_"

    const-string p2, "newNetwork_"

    const-string p3, "timeDurationOnOldNetworkSec_"

    const-string v0, "uidRanges_"

    filled-new-array {p0, p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p0

    .line 658
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u1009\u0001\u0003\u1004\u0002\u0004\u1009\u0003"

    .line 661
    sget-object p2, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 648
    :pswitch_49
    new-instance p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo-IA;)V

    return-object p0

    .line 645
    :pswitch_4f
    new-instance p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;-><init>()V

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
