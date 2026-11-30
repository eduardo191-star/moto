.class public final Landroid/net/connectivity/com/android/metrics/NetworkDescription;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "NetworkDescription.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;
    }
.end annotation


# static fields
.field public static final CAPABILITIES_FIELD_NUMBER:I = 0x5

.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

.field public static final ENTERPRISE_ID_FIELD_NUMBER:I = 0x6

.field public static final METERED_STATE_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SCORE_POLICIES_FIELD_NUMBER:I = 0x4

.field public static final TRANSPORT_TYPES_FIELD_NUMBER:I = 0x1

.field public static final VALIDATED_STATE_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private capabilities_:J

.field private enterpriseId_:I

.field private meteredState_:I

.field private scorePolicies_:J

.field private transportTypes_:I

.field private validatedState_:I


# direct methods
.method static bridge synthetic -$$Nest$msetCapabilities(Landroid/net/connectivity/com/android/metrics/NetworkDescription;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->setCapabilities(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEnterpriseId(Landroid/net/connectivity/com/android/metrics/NetworkDescription;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->setEnterpriseId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMeteredState(Landroid/net/connectivity/com/android/metrics/NetworkDescription;Landroid/net/connectivity/android/stats/connectivity/MeteredState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->setMeteredState(Landroid/net/connectivity/android/stats/connectivity/MeteredState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetScorePolicies(Landroid/net/connectivity/com/android/metrics/NetworkDescription;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->setScorePolicies(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTransportTypes(Landroid/net/connectivity/com/android/metrics/NetworkDescription;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->setTransportTypes(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetValidatedState(Landroid/net/connectivity/com/android/metrics/NetworkDescription;Landroid/net/connectivity/android/stats/connectivity/ValidatedState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->setValidatedState(Landroid/net/connectivity/android/stats/connectivity/ValidatedState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/NetworkDescription;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 868
    new-instance v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;-><init>()V

    .line 871
    sput-object v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    .line 872
    const-class v1, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;
    .registers 1

    .line 435
    sget-object v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;

    return-object v0
.end method

.method private setCapabilities(J)V
    .registers 4

    .line 287
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    .line 288
    iput-wide p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->capabilities_:J

    return-void
.end method

.method private setEnterpriseId(I)V
    .registers 3

    .line 342
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    .line 343
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->enterpriseId_:I

    return-void
.end method

.method private setMeteredState(Landroid/net/connectivity/android/stats/connectivity/MeteredState;)V
    .registers 2

    .line 122
    invoke-virtual {p1}, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->getNumber()I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->meteredState_:I

    .line 123
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    return-void
.end method

.method private setScorePolicies(J)V
    .registers 4

    .line 229
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    .line 230
    iput-wide p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->scorePolicies_:J

    return-void
.end method

.method private setTransportTypes(I)V
    .registers 3

    .line 69
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    .line 70
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->transportTypes_:I

    return-void
.end method

.method private setValidatedState(Landroid/net/connectivity/android/stats/connectivity/ValidatedState;)V
    .registers 2

    .line 173
    invoke-virtual {p1}, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->getNumber()I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->validatedState_:I

    .line 174
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    .line 810
    sget-object p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_62

    .line 861
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 854
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 839
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 841
    const-class p1, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    monitor-enter p1

    .line 842
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 844
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 847
    sput-object p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 849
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

    .line 836
    :pswitch_30
    sget-object p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    return-object p0

    .line 818
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "transportTypes_"

    const-string v2, "meteredState_"

    .line 822
    invoke-static {}, Landroid/net/connectivity/android/stats/connectivity/MeteredState;->internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    const-string v4, "validatedState_"

    .line 824
    invoke-static {}, Landroid/net/connectivity/android/stats/connectivity/ValidatedState;->internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    move-result-object v5

    const-string v6, "scorePolicies_"

    const-string v7, "capabilities_"

    const-string v8, "enterpriseId_"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    .line 829
    const-string p1, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u180c\u0001\u0003\u180c\u0002\u0004\u1002\u0003\u0005\u1002\u0004\u0006\u1004\u0005"

    .line 833
    sget-object p2, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 815
    :pswitch_56
    new-instance p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/NetworkDescription-IA;)V

    return-object p0

    .line 812
    :pswitch_5c
    new-instance p0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;-><init>()V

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
