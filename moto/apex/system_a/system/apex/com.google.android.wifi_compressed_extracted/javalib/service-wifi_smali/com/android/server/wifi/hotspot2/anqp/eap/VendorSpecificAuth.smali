.class public Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;
.super Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;
.source "VendorSpecificAuth.java"


# instance fields
.field private final mData:[B


# direct methods
.method public constructor <init>([B)V
    .registers 3

    const/16 v0, 0xdd

    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;-><init>(I)V

    .line 38
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;->mData:[B

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;I)Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;
    .registers 2

    .line 50
    new-array p1, p1, [B

    .line 51
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 52
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;-><init>([B)V

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p1, p0, :cond_4

    const/4 p0, 0x1

    return p0

    .line 64
    :cond_4
    instance-of v0, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 67
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;

    .line 68
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;->mData:[B

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;->mData:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;->mData:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VendorSpecificAuth{mData="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;->mData:[B

    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
