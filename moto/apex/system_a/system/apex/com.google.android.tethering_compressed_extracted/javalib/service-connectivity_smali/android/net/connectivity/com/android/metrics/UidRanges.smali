.class public final Landroid/net/connectivity/com/android/metrics/UidRanges;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "UidRanges.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRanges;

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final UID_RANGE_FIELD_NUMBER:I = 0x1


# instance fields
.field private uidRange_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$maddUidRange(Landroid/net/connectivity/com/android/metrics/UidRanges;Landroid/net/connectivity/com/android/metrics/UidRange;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/UidRanges;->addUidRange(Landroid/net/connectivity/com/android/metrics/UidRange;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/UidRanges;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/UidRanges;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRanges;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 372
    new-instance v0, Landroid/net/connectivity/com/android/metrics/UidRanges;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/UidRanges;-><init>()V

    .line 375
    sput-object v0, Landroid/net/connectivity/com/android/metrics/UidRanges;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRanges;

    .line 376
    const-class v1, Landroid/net/connectivity/com/android/metrics/UidRanges;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 17
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 18
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/UidRanges;->uidRange_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addUidRange(Landroid/net/connectivity/com/android/metrics/UidRange;)V
    .registers 2

    .line 80
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 81
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/UidRanges;->ensureUidRangeIsMutable()V

    .line 82
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/UidRanges;->uidRange_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureUidRangeIsMutable()V
    .registers 3

    .line 58
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/UidRanges;->uidRange_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    .line 59
    invoke-interface {v0}, Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 61
    invoke-static {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;)Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/UidRanges;->uidRange_:Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;
    .registers 1

    .line 194
    sget-object v0, Landroid/net/connectivity/com/android/metrics/UidRanges;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRanges;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 323
    sget-object p0, Landroid/net/connectivity/com/android/metrics/UidRanges$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_50

    .line 365
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 358
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 343
    :pswitch_13
    sget-object p0, Landroid/net/connectivity/com/android/metrics/UidRanges;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 345
    const-class p1, Landroid/net/connectivity/com/android/metrics/UidRanges;

    monitor-enter p1

    .line 346
    :try_start_1a
    sget-object p0, Landroid/net/connectivity/com/android/metrics/UidRanges;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 348
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Landroid/net/connectivity/com/android/metrics/UidRanges;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRanges;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 351
    sput-object p0, Landroid/net/connectivity/com/android/metrics/UidRanges;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 353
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

    .line 340
    :pswitch_2f
    sget-object p0, Landroid/net/connectivity/com/android/metrics/UidRanges;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRanges;

    return-object p0

    .line 331
    :pswitch_32
    const-string p0, "uidRange_"

    const-class p1, Landroid/net/connectivity/com/android/metrics/UidRange;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 335
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b"

    .line 337
    sget-object p2, Landroid/net/connectivity/com/android/metrics/UidRanges;->DEFAULT_INSTANCE:Landroid/net/connectivity/com/android/metrics/UidRanges;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 328
    :pswitch_43
    new-instance p0, Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/UidRanges$Builder;-><init>(Landroid/net/connectivity/com/android/metrics/UidRanges-IA;)V

    return-object p0

    .line 325
    :pswitch_49
    new-instance p0, Landroid/net/connectivity/com/android/metrics/UidRanges;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/UidRanges;-><init>()V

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
