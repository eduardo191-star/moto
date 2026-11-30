.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final CONNECTION_DURATION_SEC_FIELD_NUMBER:I = 0x3

.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

.field public static final NUM_ASSOCIATION_REJECTION_FIELD_NUMBER:I = 0x4

.field public static final NUM_ASSOCIATION_TIMEOUT_FIELD_NUMBER:I = 0x5

.field public static final NUM_AUTHENTICATION_FAILURE_FIELD_NUMBER:I = 0x6

.field public static final NUM_CONNECTION_ATTEMPT_FIELD_NUMBER:I = 0x1

.field public static final NUM_CONNECTION_FAILURE_FIELD_NUMBER:I = 0x2

.field public static final NUM_DISCONNECTION_FIELD_NUMBER:I = 0x9

.field public static final NUM_DISCONNECTION_NONLOCAL_CONNECTING_FIELD_NUMBER:I = 0xa

.field public static final NUM_DISCONNECTION_NONLOCAL_FIELD_NUMBER:I = 0x8

.field public static final NUM_SHORT_CONNECTION_NONLOCAL_FIELD_NUMBER:I = 0x7

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;


# instance fields
.field private bitField0_:I

.field private connectionDurationSec_:I

.field private numAssociationRejection_:I

.field private numAssociationTimeout_:I

.field private numAuthenticationFailure_:I

.field private numConnectionAttempt_:I

.field private numConnectionFailure_:I

.field private numDisconnectionNonlocalConnecting_:I

.field private numDisconnectionNonlocal_:I

.field private numDisconnection_:I

.field private numShortConnectionNonlocal_:I


# direct methods
.method static bridge synthetic -$$Nest$msetConnectionDurationSec(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->setConnectionDurationSec(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumAssociationRejection(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->setNumAssociationRejection(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumAssociationTimeout(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->setNumAssociationTimeout(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumAuthenticationFailure(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->setNumAuthenticationFailure(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumConnectionAttempt(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->setNumConnectionAttempt(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumConnectionFailure(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->setNumConnectionFailure(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumDisconnection(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->setNumDisconnection(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumDisconnectionNonlocal(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->setNumDisconnectionNonlocal(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumDisconnectionNonlocalConnecting(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->setNumDisconnectionNonlocalConnecting(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetNumShortConnectionNonlocal(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->setNumShortConnectionNonlocal(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 12417
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;-><init>()V

    .line 12420
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    .line 12421
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 11206
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;
    .registers 1

    .line 12426
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 1

    .line 11798
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    return-object v0
.end method

.method private setConnectionDurationSec(I)V
    .registers 3

    .line 11348
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    .line 11349
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->connectionDurationSec_:I

    return-void
.end method

.method private setNumAssociationRejection(I)V
    .registers 3

    .line 11398
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    .line 11399
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numAssociationRejection_:I

    return-void
.end method

.method private setNumAssociationTimeout(I)V
    .registers 3

    .line 11448
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    .line 11449
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numAssociationTimeout_:I

    return-void
.end method

.method private setNumAuthenticationFailure(I)V
    .registers 3

    .line 11498
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    .line 11499
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numAuthenticationFailure_:I

    return-void
.end method

.method private setNumConnectionAttempt(I)V
    .registers 3

    .line 11244
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    .line 11245
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numConnectionAttempt_:I

    return-void
.end method

.method private setNumConnectionFailure(I)V
    .registers 3

    .line 11297
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    .line 11298
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numConnectionFailure_:I

    return-void
.end method

.method private setNumDisconnection(I)V
    .registers 3

    .line 11656
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    or-int/lit16 v0, v0, 0x100

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    .line 11657
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numDisconnection_:I

    return-void
.end method

.method private setNumDisconnectionNonlocal(I)V
    .registers 3

    .line 11605
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    .line 11606
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numDisconnectionNonlocal_:I

    return-void
.end method

.method private setNumDisconnectionNonlocalConnecting(I)V
    .registers 3

    .line 11706
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    or-int/lit16 v0, v0, 0x200

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    .line 11707
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numDisconnectionNonlocalConnecting_:I

    return-void
.end method

.method private setNumShortConnectionNonlocal(I)V
    .registers 3

    .line 11551
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x40

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    .line 11552
    iput p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numShortConnectionNonlocal_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    .line 12357
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_62

    .line 12410
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 12403
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 12388
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 12390
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    monitor-enter p1

    .line 12391
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 12393
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 12396
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 12398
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

    .line 12385
    :pswitch_30
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    return-object p0

    .line 12365
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "numConnectionAttempt_"

    const-string v2, "numConnectionFailure_"

    const-string v3, "connectionDurationSec_"

    const-string v4, "numAssociationRejection_"

    const-string v5, "numAssociationTimeout_"

    const-string v6, "numAuthenticationFailure_"

    const-string v7, "numShortConnectionNonlocal_"

    const-string v8, "numDisconnectionNonlocal_"

    const-string v9, "numDisconnection_"

    const-string v10, "numDisconnectionNonlocalConnecting_"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    move-result-object p0

    .line 12378
    const-string p1, "\u0001\n\u0000\u0001\u0001\n\n\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u1004\u0003\u0005\u1004\u0004\u0006\u1004\u0005\u0007\u1004\u0006\u0008\u1004\u0007\t\u1004\u0008\n\u1004\t"

    .line 12382
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 12362
    :pswitch_56
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 12359
    :pswitch_5c
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;-><init>()V

    return-object p0

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_5c
        :pswitch_56
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getConnectionDurationSec()I
    .registers 1

    .line 11337
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->connectionDurationSec_:I

    return p0
.end method

.method public getNumAssociationRejection()I
    .registers 1

    .line 11387
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numAssociationRejection_:I

    return p0
.end method

.method public getNumAssociationTimeout()I
    .registers 1

    .line 11437
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numAssociationTimeout_:I

    return p0
.end method

.method public getNumAuthenticationFailure()I
    .registers 1

    .line 11487
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numAuthenticationFailure_:I

    return p0
.end method

.method public getNumConnectionAttempt()I
    .registers 1

    .line 11233
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numConnectionAttempt_:I

    return p0
.end method

.method public getNumConnectionFailure()I
    .registers 1

    .line 11285
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numConnectionFailure_:I

    return p0
.end method

.method public getNumDisconnection()I
    .registers 1

    .line 11645
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numDisconnection_:I

    return p0
.end method

.method public getNumDisconnectionNonlocal()I
    .registers 1

    .line 11593
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numDisconnectionNonlocal_:I

    return p0
.end method

.method public getNumDisconnectionNonlocalConnecting()I
    .registers 1

    .line 11695
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numDisconnectionNonlocalConnecting_:I

    return p0
.end method

.method public getNumShortConnectionNonlocal()I
    .registers 1

    .line 11539
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->numShortConnectionNonlocal_:I

    return p0
.end method

.method public hasConnectionDurationSec()Z
    .registers 1

    .line 11325
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumAssociationRejection()Z
    .registers 1

    .line 11375
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumAssociationTimeout()Z
    .registers 1

    .line 11425
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumAuthenticationFailure()Z
    .registers 1

    .line 11475
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumConnectionAttempt()Z
    .registers 2

    .line 11221
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumConnectionFailure()Z
    .registers 1

    .line 11272
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumDisconnection()Z
    .registers 1

    .line 11633
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    and-int/lit16 p0, p0, 0x100

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumDisconnectionNonlocal()Z
    .registers 1

    .line 11580
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumDisconnectionNonlocalConnecting()Z
    .registers 1

    .line 11683
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    and-int/lit16 p0, p0, 0x200

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasNumShortConnectionNonlocal()Z
    .registers 1

    .line 11526
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
