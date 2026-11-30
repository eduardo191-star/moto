.class public Lcom/android/server/wifi/hotspot2/anqp/RawByteElement;
.super Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
.source "RawByteElement.java"


# instance fields
.field private final mPayload:[B


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V
    .registers 3

    .line 32
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;-><init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)V

    .line 33
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/anqp/RawByteElement;->mPayload:[B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 59
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/RawByteElement;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 62
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/RawByteElement;

    .line 63
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;->getID()Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;->getID()Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    move-result-object v3

    if-ne v1, v3, :cond_21

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/RawByteElement;->mPayload:[B

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/RawByteElement;->mPayload:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public getPayload()[B
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/RawByteElement;->mPayload:[B

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 68
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/RawByteElement;->mPayload:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method
