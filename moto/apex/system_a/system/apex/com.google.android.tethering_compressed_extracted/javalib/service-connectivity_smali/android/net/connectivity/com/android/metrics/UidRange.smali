.class public final Landroid/net/connectivity/com/android/metrics/UidRange;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "UidRange.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/UidRange$Builder;
    }
.end annotation


# static fields
.field public static final BEGIN_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRange;

.field public static final END_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private begin_:I

.field private bitField0_:I

.field private end_:I


# direct methods
.method static bridge synthetic -$$Nest$msetBegin(Landroid/net/connectivity/com/android/metrics/UidRange;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/UidRange;->setBegin(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEnd(Landroid/net/connectivity/com/android/metrics/UidRange;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/UidRange;->setEnd(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/UidRange;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/UidRange;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRange;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 325
    new-instance v0, Landroid/net/connectivity/com/android/metrics/UidRange;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/UidRange;-><init>()V

    .line 328
    sput-object v0, Landroid/net/connectivity/com/android/metrics/UidRange;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRange;

    .line 329
    const-class v1, Landroid/net/connectivity/com/android/metrics/UidRange;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/UidRange$Builder;
    .registers 1

    .line 170
    sget-object v0, Landroid/net/connectivity/com/android/metrics/UidRange;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRange;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/UidRange$Builder;

    return-object v0
.end method

.method private setBegin(I)V
    .registers 3

    .line 48
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/UidRange;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/UidRange;->bitField0_:I

    .line 49
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/UidRange;->begin_:I

    return-void
.end method

.method private setEnd(I)V
    .registers 3

    .line 82
    iget v0, p0, Landroid/net/connectivity/com/android/metrics/UidRange;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/connectivity/com/android/metrics/UidRange;->bitField0_:I

    .line 83
    iput p1, p0, Landroid/net/connectivity/com/android/metrics/UidRange;->end_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 274
    sget-object p0, Landroid/net/connectivity/com/android/metrics/UidRange$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_52

    .line 318
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 311
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 296
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/UidRange;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 298
    const-class p1, Landroid/net/connectivity/com/android/metrics/UidRange;

    monitor-enter p1

    .line 299
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/UidRange;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 301
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/UidRange;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRange;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 304
    sput-object p0, Landroid/net/connectivity/com/android/metrics/UidRange;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 306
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

    .line 293
    :pswitch_2f
    sget-object p0, Landroid/net/connectivity/com/android/metrics/UidRange;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRange;

    return-object p0

    .line 282
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "begin_"

    const-string p2, "end_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 287
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1004\u0001"

    .line 290
    sget-object p2, Landroid/net/connectivity/com/android/metrics/UidRange;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRange;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 279
    :pswitch_45
    new-instance p0, Landroid/net/connectivity/com/android/metrics/UidRange$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/UidRange$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/UidRange-IA;)V

    return-object p0

    .line 276
    :pswitch_4b
    new-instance p0, Landroid/net/connectivity/com/android/metrics/UidRange;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/UidRange;-><init>()V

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
