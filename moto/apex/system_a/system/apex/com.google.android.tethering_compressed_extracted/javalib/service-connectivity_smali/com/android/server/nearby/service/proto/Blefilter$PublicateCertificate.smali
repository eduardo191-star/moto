.class public final Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;
    }
.end annotation


# static fields
.field public static final AUTHENTICITY_KEY_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

.field public static final METADATA_ENCRYPTION_KEY_TAG_FIELD_NUMBER:I = 0x2

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field


# instance fields
.field private authenticityKey_:Landroid/net/connectivity/com/google/protobuf/ByteString;

.field private bitField0_:I

.field private metadataEncryptionKeyTag_:Landroid/net/connectivity/com/google/protobuf/ByteString;


# direct methods
.method static bridge synthetic -$$Nest$msetAuthenticityKey(Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;Landroid/net/connectivity/com/google/protobuf/ByteString;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->setAuthenticityKey(Landroid/net/connectivity/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMetadataEncryptionKeyTag(Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;Landroid/net/connectivity/com/google/protobuf/ByteString;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->setMetadataEncryptionKeyTag(Landroid/net/connectivity/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 368
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    invoke-direct {v0}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;-><init>()V

    .line 371
    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    .line 372
    const-class v1, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 57
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 58
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/ByteString;->EMPTY:Landroid/net/connectivity/com/google/protobuf/ByteString;

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->authenticityKey_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    .line 59
    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->metadataEncryptionKeyTag_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-void
.end method

.method public static newBuilder()Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;
    .registers 1

    .line 209
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->createBuilder()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;

    return-object v0
.end method

.method private setAuthenticityKey(Landroid/net/connectivity/com/google/protobuf/ByteString;)V
    .registers 3

    .line 85
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 86
    iget v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->bitField0_:I

    .line 87
    iput-object p1, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->authenticityKey_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-void
.end method

.method private setMetadataEncryptionKeyTag(Landroid/net/connectivity/com/google/protobuf/ByteString;)V
    .registers 3

    .line 120
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 121
    iget v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->bitField0_:I

    .line 122
    iput-object p1, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->metadataEncryptionKeyTag_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 317
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_52

    .line 361
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 354
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 339
    :pswitch_13
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2e

    .line 341
    const-class p1, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    monitor-enter p1

    .line 342
    :try_start_1a
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2a

    .line 344
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 347
    sput-object p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_2c

    .line 349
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

    .line 336
    :pswitch_2f
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    return-object p0

    .line 325
    :pswitch_32
    const-string p0, "bitField0_"

    const-string p1, "authenticityKey_"

    const-string p2, "metadataEncryptionKeyTag_"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 330
    const-string p1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u100a\u0000\u0002\u100a\u0001"

    .line 333
    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 322
    :pswitch_45
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;-><init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V

    return-object p0

    .line 319
    :pswitch_4b
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;-><init>()V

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
