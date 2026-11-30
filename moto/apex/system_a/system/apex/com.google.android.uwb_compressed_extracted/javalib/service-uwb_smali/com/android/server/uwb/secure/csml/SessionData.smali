.class public Lcom/android/server/uwb/secure/csml/SessionData;
.super Ljava/lang/Object;
.source "SessionData.java"


# static fields
.field public static SESSION_DATA_COUNT_MAX:I = 0x8

.field public static final TAG:Ljava/lang/String; = "SessionData"

.field public static UWB_SESSION_DATA_VERSION_MAJOR:I = 0x1

.field public static UWB_SESSION_DATA_VERSION_MAJOR_CURRENT:I = 0x1

.field public static UWB_SESSION_DATA_VERSION_MINOR:I = 0x1

.field public static UWB_SESSION_DATA_VERSION_MINOR_CURRENT:I = 0x1

.field public static UWB_SESSION_ID:I = 0x81

.field public static UWB_SUB_SESSION_ID:I = 0x82


# instance fields
.field public mConfigurationParams:Ljava/util/Optional;

.field public mSecureRangingInfo:Ljava/util/Optional;

.field public final mSessionId:I

.field public final mSubSessionId:Ljava/util/Optional;


# direct methods
.method public static synthetic $r8$lambda$UGKxvRxKKlURXj7RXWFZYXRILE4(Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V
    .registers 4

    .line 79
    sget v0, Lcom/android/server/uwb/secure/csml/SessionData;->UWB_SUB_SESSION_ID:I

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 81
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 80
    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 81
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    .line 79
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$hQStPyg7nZPwTag-fkHgX93OULU(Lcom/android/server/uwb/params/TlvBuffer$Builder;Lcom/android/server/uwb/secure/csml/SecureRangingInfo;)V
    .registers 3

    const/16 v0, 0xa5

    .line 87
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->toBytes()[B

    move-result-object p1

    .line 86
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$ms5YKLjDS0fS771_aCyXRVC-SXA(Lcom/android/server/uwb/params/TlvBuffer$Builder;Lcom/android/server/uwb/secure/csml/ConfigurationParams;)V
    .registers 3

    const/16 v0, 0xa3

    .line 84
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->toBytes()[B

    move-result-object p1

    .line 83
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(ILjava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V
    .registers 5

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput p1, p0, Lcom/android/server/uwb/secure/csml/SessionData;->mSessionId:I

    .line 61
    iput-object p2, p0, Lcom/android/server/uwb/secure/csml/SessionData;->mSubSessionId:Ljava/util/Optional;

    .line 62
    iput-object p3, p0, Lcom/android/server/uwb/secure/csml/SessionData;->mConfigurationParams:Ljava/util/Optional;

    .line 63
    iput-object p4, p0, Lcom/android/server/uwb/secure/csml/SessionData;->mSecureRangingInfo:Ljava/util/Optional;

    return-void
.end method

.method synthetic constructor <init>(ILjava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/SessionData-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/secure/csml/SessionData;-><init>(ILjava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-void
.end method

.method public static fromBytes([B)Lcom/android/server/uwb/secure/csml/SessionData;
    .registers 4

    .line 108
    new-instance v0, Lcom/android/server/uwb/params/TlvDecoderBuffer;

    sget v1, Lcom/android/server/uwb/secure/csml/SessionData;->SESSION_DATA_COUNT_MAX:I

    invoke-direct {v0, p0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;-><init>([BI)V

    .line 109
    invoke-virtual {v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->parse()Z

    const/16 p0, 0x80

    .line 111
    invoke-static {v0, p0}, Lcom/android/server/uwb/secure/csml/SessionData;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_9f

    .line 112
    invoke-virtual {v0, p0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object p0

    .line 113
    array-length v1, p0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_82

    invoke-static {p0}, Lcom/android/server/uwb/secure/csml/SessionData;->versionCheck([B)Z

    move-result v1

    if-eqz v1, :cond_82

    .line 114
    new-instance p0, Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    invoke-direct {p0}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;-><init>()V

    .line 115
    sget v1, Lcom/android/server/uwb/secure/csml/SessionData;->UWB_SESSION_ID:I

    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/SessionData;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 116
    sget v1, Lcom/android/server/uwb/secure/csml/SessionData;->UWB_SESSION_ID:I

    .line 117
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 116
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->setSessionId(I)Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    .line 119
    :cond_3e
    sget v1, Lcom/android/server/uwb/secure/csml/SessionData;->UWB_SUB_SESSION_ID:I

    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/SessionData;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v1

    if-eqz v1, :cond_57

    .line 120
    sget v1, Lcom/android/server/uwb/secure/csml/SessionData;->UWB_SUB_SESSION_ID:I

    .line 121
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 120
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->setSubSessionId(I)Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    :cond_57
    const/16 v1, 0xa3

    .line 123
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/SessionData;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_6a

    .line 124
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v1

    .line 126
    invoke-static {v1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->fromBytes([B)Lcom/android/server/uwb/secure/csml/ConfigurationParams;

    move-result-object v1

    .line 125
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->setConfigParams(Lcom/android/server/uwb/secure/csml/ConfigurationParams;)Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    :cond_6a
    const/16 v1, 0xa5

    .line 128
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/SessionData;->isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 129
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v0

    .line 131
    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->fromBytes([B)Lcom/android/server/uwb/secure/csml/SecureRangingInfo;

    move-result-object v0

    .line 130
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->setSecureRangingInfo(Lcom/android/server/uwb/secure/csml/SecureRangingInfo;)Lcom/android/server/uwb/secure/csml/SessionData$Builder;

    .line 133
    :cond_7d
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/SessionData$Builder;->build()Lcom/android/server/uwb/secure/csml/SessionData;

    move-result-object p0

    return-object p0

    .line 135
    :cond_82
    sget-object v0, Lcom/android/server/uwb/secure/csml/SessionData;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UWB_SESSION_DATA_VERSION "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " Not supported"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a6

    .line 138
    :cond_9f
    sget-object p0, Lcom/android/server/uwb/secure/csml/SessionData;->TAG:Ljava/lang/String;

    const-string v0, "Controlee info version is not included. Failure !"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_a6
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isPresent(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Z
    .registers 2

    .line 94
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_7

    .line 97
    :catch_4
    :try_start_4
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_7} :catch_9

    :goto_7
    const/4 p0, 0x1

    return p0

    :catch_9
    const/4 p0, 0x0

    return p0
.end method

.method private static versionCheck([B)Z
    .registers 4

    const/4 v0, 0x0

    .line 144
    aget-byte v1, p0, v0

    sget v2, Lcom/android/server/uwb/secure/csml/SessionData;->UWB_SESSION_DATA_VERSION_MAJOR:I

    if-ne v1, v2, :cond_f

    const/4 v1, 0x1

    aget-byte p0, p0, v1

    sget v2, Lcom/android/server/uwb/secure/csml/SessionData;->UWB_SESSION_DATA_VERSION_MINOR:I

    if-ne p0, v2, :cond_f

    return v1

    :cond_f
    return v0
.end method


# virtual methods
.method public toBytes()[B
    .registers 6

    .line 71
    new-instance v0, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    sget v1, Lcom/android/server/uwb/secure/csml/SessionData;->UWB_SESSION_DATA_VERSION_MAJOR_CURRENT:I

    int-to-byte v1, v1

    sget v2, Lcom/android/server/uwb/secure/csml/SessionData;->UWB_SESSION_DATA_VERSION_MINOR_CURRENT:I

    int-to-byte v2, v2

    const/4 v3, 0x2

    new-array v3, v3, [B

    const/4 v4, 0x0

    aput-byte v1, v3, v4

    const/4 v1, 0x1

    aput-byte v2, v3, v1

    const/16 v1, 0x80

    .line 72
    invoke-virtual {v0, v1, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    .line 76
    sget v1, Lcom/android/server/uwb/secure/csml/SessionData;->UWB_SESSION_ID:I

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget v3, p0, Lcom/android/server/uwb/secure/csml/SessionData;->mSessionId:I

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 77
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    .line 76
    invoke-virtual {v0, v1, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 78
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/SessionData;->mSubSessionId:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/SessionData$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/SessionData$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 82
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/SessionData;->mConfigurationParams:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/SessionData$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/SessionData$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 85
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/SessionData;->mSecureRangingInfo:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/secure/csml/SessionData$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/android/server/uwb/secure/csml/SessionData$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {p0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 89
    invoke-virtual {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/params/TlvBuffer;->getByteArray()[B

    move-result-object p0

    return-object p0
.end method
