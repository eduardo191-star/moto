.class public Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;
.super Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;
.source "CredentialType.java"


# static fields
.field public static final EXPECTED_LENGTH_VALUE:I = 0x1


# instance fields
.field private final mType:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 53
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;-><init>(I)V

    .line 54
    iput p2, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;->mType:I

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;IZ)Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;
    .registers 4

    const/4 v0, 0x1

    if-ne p1, v0, :cond_14

    .line 72
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    if-eqz p2, :cond_d

    const/4 p1, 0x6

    goto :goto_e

    :cond_d
    const/4 p1, 0x5

    .line 75
    :goto_e
    new-instance p2, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;

    invoke-direct {p2, p1, p0}, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;-><init>(II)V

    return-object p2

    .line 70
    :cond_14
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

    .line 87
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 90
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;

    .line 91
    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;->mType:I

    iget p1, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;->mType:I

    if-ne p0, p1, :cond_13

    return v0

    :cond_13
    return v2
.end method

.method public hashCode()I
    .registers 1

    .line 96
    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;->mType:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CredentialType{mType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;->mType:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
