.class public final Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential$Builder;
    }
.end annotation


# static fields
.field public static final AUTHENTICITY_KEY_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

.field public static final ENCRYPTED_METADATA_FIELD_NUMBER:I = 0x4

.field public static final ENCRYPTED_METADATA_TAG_FIELD_NUMBER:I = 0x5

.field private static volatile PARSER:Landroid/net/connectivity/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PUBLIC_KEY_FIELD_NUMBER:I = 0x3

.field public static final SECRET_ID_FIELD_NUMBER:I = 0x1


# instance fields
.field private authenticityKey_:Landroid/net/connectivity/com/google/protobuf/ByteString;

.field private bitField0_:I

.field private encryptedMetadataTag_:Landroid/net/connectivity/com/google/protobuf/ByteString;

.field private encryptedMetadata_:Landroid/net/connectivity/com/google/protobuf/ByteString;

.field private publicKey_:Landroid/net/connectivity/com/google/protobuf/ByteString;

.field private secretId_:Landroid/net/connectivity/com/google/protobuf/ByteString;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 983
    new-instance v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    invoke-direct {v0}, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;-><init>()V

    .line 986
    sput-object v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    .line 987
    const-class v1, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 458
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 459
    sget-object v0, Landroid/net/connectivity/com/google/protobuf/ByteString;->EMPTY:Landroid/net/connectivity/com/google/protobuf/ByteString;

    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->secretId_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    .line 460
    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->authenticityKey_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    .line 461
    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->publicKey_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    .line 462
    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->encryptedMetadata_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    .line 463
    iput-object v0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->encryptedMetadataTag_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;
    .registers 1

    .line 992
    sget-object v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    return-object v0
.end method


# virtual methods
.method protected final dynamicMethod(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 929
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_58

    .line 976
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 969
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 954
    :pswitch_13
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 956
    const-class p1, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    monitor-enter p1

    .line 957
    :try_start_1a
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 959
    new-instance p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    .line 962
    sput-object p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->PARSER:Landroid/net/connectivity/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 964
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

    .line 951
    :pswitch_30
    sget-object p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    return-object p0

    .line 937
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "secretId_"

    const-string v2, "authenticityKey_"

    const-string v3, "publicKey_"

    const-string v4, "encryptedMetadata_"

    const-string v5, "encryptedMetadataTag_"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 945
    const-string p1, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001\u100a\u0000\u0002\u100a\u0001\u0003\u100a\u0002\u0004\u100a\u0003\u0005\u100a\u0004"

    .line 948
    sget-object p2, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->DEFAULT_INSTANCE:Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    invoke-static {p2, p1, p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Landroid/net/connectivity/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 934
    :pswitch_4c
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential$Builder;-><init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V

    return-object p0

    .line 931
    :pswitch_52
    new-instance p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;

    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;-><init>()V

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

.method public getAuthenticityKey()Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 1

    .line 517
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->authenticityKey_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-object p0
.end method

.method public getEncryptedMetadata()Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 1

    .line 587
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->encryptedMetadata_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-object p0
.end method

.method public getEncryptedMetadataTag()Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 1

    .line 622
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->encryptedMetadataTag_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-object p0
.end method

.method public getPublicKey()Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 1

    .line 552
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->publicKey_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-object p0
.end method

.method public getSecretId()Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 1

    .line 482
    iget-object p0, p0, Lcom/android/server/nearby/service/proto/Blefilter$PublicCredential;->secretId_:Landroid/net/connectivity/com/google/protobuf/ByteString;

    return-object p0
.end method
