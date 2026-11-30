.class public Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;
.super Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;
.source "NonEAPInnerAuth.java"


# static fields
.field private static final AUTH_TYPE_MAP:Ljava/util/Map;

.field public static final EXPECTED_LENGTH_VALUE:I = 0x1


# instance fields
.field private final mAuthType:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;->AUTH_TYPE_MAP:Ljava/util/Map;

    const/4 v1, 0x1

    .line 43
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "PAP"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    .line 44
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "CHAP"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x3

    .line 45
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "MS-CHAP"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x4

    .line 46
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "MS-CHAP-V2"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    const/4 v0, 0x2

    .line 55
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;-><init>(I)V

    .line 56
    iput p1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;->mAuthType:I

    return-void
.end method

.method public static getAuthTypeID(Ljava/lang/String;)I
    .registers 3

    .line 82
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;->AUTH_TYPE_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 83
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;I)Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_f

    .line 71
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    .line 72
    new-instance p1, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;-><init>(I)V

    return-object p1

    .line 69
    :cond_f
    const-string p0, "Invalid length: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 93
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 96
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;

    .line 97
    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;->mAuthType:I

    iget p1, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;->mAuthType:I

    if-ne p0, p1, :cond_13

    return v0

    :cond_13
    return v2
.end method

.method public hashCode()I
    .registers 1

    .line 102
    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;->mAuthType:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NonEAPInnerAuth{mAuthType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;->mAuthType:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
