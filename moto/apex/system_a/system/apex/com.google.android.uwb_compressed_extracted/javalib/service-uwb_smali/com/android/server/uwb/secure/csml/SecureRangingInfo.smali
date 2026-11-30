.class Lcom/android/server/uwb/secure/csml/SecureRangingInfo;
.super Ljava/lang/Object;
.source "SecureRangingInfo.java"


# instance fields
.field public final susAdditionalParams:Ljava/util/Optional;

.field public final uwbSessionKeyInfo:Ljava/util/Optional;

.field public final uwbSubSessionKeyInfo:Ljava/util/Optional;


# direct methods
.method public static synthetic $r8$lambda$Ae0MAqlT1zxqoxtRsVXAYiZwAak(Lcom/android/server/uwb/params/TlvBuffer$Builder;[B)V
    .registers 3

    const/16 v0, 0x81

    .line 57
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$pfAcHIqu7-dAViFsSfgJTq4SVRg(Lcom/android/server/uwb/params/TlvBuffer$Builder;[B)V
    .registers 3

    const/16 v0, 0x82

    .line 59
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$tJGO9EWz0g5oGGREbR_yTuXQhtc(Lcom/android/server/uwb/params/TlvBuffer$Builder;[B)V
    .registers 3

    const/16 v0, 0x80

    .line 55
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method

.method private constructor <init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V
    .registers 4

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->uwbSessionKeyInfo:Ljava/util/Optional;

    .line 47
    iput-object p2, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->uwbSubSessionKeyInfo:Ljava/util/Optional;

    .line 48
    iput-object p3, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->susAdditionalParams:Ljava/util/Optional;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/SecureRangingInfo-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-void
.end method

.method static fromBytes([B)Lcom/android/server/uwb/secure/csml/SecureRangingInfo;
    .registers 5

    .line 76
    new-instance v0, Lcom/android/server/uwb/params/TlvDecoderBuffer;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;-><init>([BI)V

    .line 78
    invoke-virtual {v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->parse()Z

    .line 80
    new-instance p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;

    const/16 v1, 0x80

    .line 81
    invoke-static {v0, v1}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->getByteArrayValue(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Ljava/util/Optional;

    move-result-object v1

    const/16 v2, 0x81

    .line 82
    invoke-static {v0, v2}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->getByteArrayValue(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Ljava/util/Optional;

    move-result-object v2

    const/16 v3, 0x82

    .line 83
    invoke-static {v0, v3}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->getByteArrayValue(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Ljava/util/Optional;

    move-result-object v0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-object p0
.end method

.method private static getByteArrayValue(Lcom/android/server/uwb/params/TlvDecoderBuffer;I)Ljava/util/Optional;
    .registers 2

    .line 67
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    .line 69
    :catch_9
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method toBytes()[B
    .registers 4

    .line 54
    new-instance v0, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    .line 55
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->uwbSessionKeyInfo:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 57
    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->uwbSubSessionKeyInfo:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 59
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/SecureRangingInfo;->susAdditionalParams:Ljava/util/Optional;

    new-instance v1, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/android/server/uwb/secure/csml/SecureRangingInfo$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/params/TlvBuffer$Builder;)V

    invoke-virtual {p0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 61
    invoke-virtual {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/params/TlvBuffer;->getByteArray()[B

    move-result-object p0

    return-object p0
.end method
