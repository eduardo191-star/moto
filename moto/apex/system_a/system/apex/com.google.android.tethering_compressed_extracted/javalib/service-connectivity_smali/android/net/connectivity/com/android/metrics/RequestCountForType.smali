.class public final Landroid/net/connectivity/com/android/metrics/RequestCountForType;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "RequestCountForType.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/RequestCountForType$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/RequestCountForType;

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final REQUEST_COUNT_FIELD_NUMBER:I = 0x2

.field public static final REQUEST_TYPE_FIELD_NUMBER:I = 0x1


# instance fields
.field private bitField0_:I

.field private requestCount_:I

.field private requestType_:I


# direct methods
.method static bridge synthetic -$$Nest$msetRequestCount(Landroid/net/connectivity/com/android/metrics/RequestCountForType;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->setRequestCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRequestType(Landroid/net/connectivity/com/android/metrics/RequestCountForType;Landroid/net/connectivity/android/stats/connectivity/RequestType;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->setRequestType(Landroid/net/connectivity/android/stats/connectivity/RequestType;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/RequestCountForType;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 397
    new-instance v0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/RequestCountForType;-><init>()V

    .line 400
    sput-object v0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    .line 401
    const-class v1, Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/RequestCountForType$Builder;
    .registers 1

    .line 206
    sget-object v0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/RequestCountForType$Builder;

    return-object v0
.end method

.method private setRequestCount(I)V
    .registers 3

    .line 114
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->bitField0_:I

    .line 115
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->requestCount_:I

    return-void
.end method

.method private setRequestType(Landroid/net/connectivity/android/stats/connectivity/RequestType;)V
    .registers 2

    .line 64
    invoke-virtual {p1}, Landroid/net/connectivity/android/stats/connectivity/RequestType;->getNumber()I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->requestType_:I

    .line 65
    iget p1, p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->bitField0_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 345
    sget-object p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_56

    .line 390
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 383
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 368
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 370
    const-class p1, Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    monitor-enter p1

    .line 371
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 373
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 376
    sput-object p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 378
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

    .line 365
    :pswitch_2f
    sget-object p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    return-object p0

    .line 353
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "requestType_"

    .line 356
    invoke-static {}, Landroid/net/connectivity/android/stats/connectivity/RequestType;->internalGetVerifier()Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    move-result-object p2

    const-string p3, "requestCount_"

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    .line 359
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u180c\u0000\u0002\u1004\u0001"

    .line 362
    sget-object p2, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 350
    :pswitch_49
    new-instance p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/RequestCountForType$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/RequestCountForType-IA;)V

    return-object p0

    .line 347
    :pswitch_4f
    new-instance p0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/RequestCountForType;-><init>()V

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
