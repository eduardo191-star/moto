.class public Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;
.super Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;
.source "InnerAuthEAP.java"


# static fields
.field public static final EXPECTED_LENGTH_VALUE:I = 0x1


# instance fields
.field private final mEAPMethodID:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    const/4 v0, 0x3

    .line 40
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;-><init>(I)V

    .line 41
    iput p1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;->mEAPMethodID:I

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;I)Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_f

    .line 57
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    .line 58
    new-instance p1, Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;-><init>(I)V

    return-object p1

    .line 55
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

    .line 70
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 73
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;

    .line 74
    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;->mEAPMethodID:I

    iget p1, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;->mEAPMethodID:I

    if-ne p0, p1, :cond_13

    return v0

    :cond_13
    return v2
.end method

.method public hashCode()I
    .registers 1

    .line 79
    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;->mEAPMethodID:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "InnerAuthEAP{mEAPMethodID="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;->mEAPMethodID:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
