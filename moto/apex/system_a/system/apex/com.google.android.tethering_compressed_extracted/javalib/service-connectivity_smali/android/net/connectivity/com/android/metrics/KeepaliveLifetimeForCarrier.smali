.class public final Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "KeepaliveLifetimeForCarrier.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;
    }
.end annotation


# static fields
.field public static final ACTIVE_LIFETIME_MSEC_FIELD_NUMBER:I = 0x5

.field public static final CARRIER_ID_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

.field public static final INTERVALS_MSEC_FIELD_NUMBER:I = 0x3

.field public static final LIFETIME_MSEC_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final TRANSPORT_TYPES_FIELD_NUMBER:I = 0x2


# instance fields
.field private activeLifetimeMsec_:I

.field private bitField0_:I

.field private carrierId_:I

.field private intervalsMsec_:I

.field private lifetimeMsec_:I

.field private transportTypes_:I


# direct methods
.method static bridge synthetic -$$Nest$msetActiveLifetimeMsec(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->setActiveLifetimeMsec(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetCarrierId(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->setCarrierId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetIntervalsMsec(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->setIntervalsMsec(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetLifetimeMsec(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->setLifetimeMsec(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTransportTypes(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->setTransportTypes(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 722
    new-instance v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;-><init>()V

    .line 725
    sput-object v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    .line 726
    const-class v1, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;
    .registers 1

    .line 364
    sget-object v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;

    return-object v0
.end method

.method private setActiveLifetimeMsec(I)V
    .registers 3

    .line 272
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->bitField0_:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->bitField0_:I

    .line 273
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->activeLifetimeMsec_:I

    return-void
.end method

.method private setCarrierId(I)V
    .registers 3

    .line 64
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->bitField0_:I

    .line 65
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->carrierId_:I

    return-void
.end method

.method private setIntervalsMsec(I)V
    .registers 3

    .line 172
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->bitField0_:I

    .line 173
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->intervalsMsec_:I

    return-void
.end method

.method private setLifetimeMsec(I)V
    .registers 3

    .line 222
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->bitField0_:I

    .line 223
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->lifetimeMsec_:I

    return-void
.end method

.method private setTransportTypes(I)V
    .registers 3

    .line 120
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->bitField0_:I

    .line 121
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->transportTypes_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 668
    sget-object p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 715
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 708
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 693
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 695
    const-class p1, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    monitor-enter p1

    .line 696
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 698
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 701
    sput-object p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 703
    :cond_2b
    :goto_2b
    monitor-exit p1

    return-object p0

    :goto_2d
    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_28

    throw p0

    :cond_2f
    return-object p0

    .line 690
    :pswitch_30
    sget-object p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    return-object p0

    .line 676
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "carrierId_"

    const-string v2, "transportTypes_"

    const-string v3, "intervalsMsec_"

    const-string v4, "lifetimeMsec_"

    const-string v5, "activeLifetimeMsec_"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 684
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u1004\u0003\u0005\u1004\u0004"

    .line 687
    sget-object p2, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 673
    :pswitch_4c
    new-instance p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier-IA;)V

    return-object p0

    .line 670
    :pswitch_52
    new-instance p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;-><init>()V

    return-object p0

    :pswitch_data_58
    .packed-switch 0x1
        :pswitch_52
        :pswitch_4c
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getActiveLifetimeMsec()I
    .registers 1

    .line 261
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->activeLifetimeMsec_:I

    return p0
.end method

.method public getLifetimeMsec()I
    .registers 1

    .line 211
    iget p0, p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->lifetimeMsec_:I

    return p0
.end method
