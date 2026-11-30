.class public Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;
.super Ljava/lang/Object;
.source "TlvDecoderBuffer.java"


# instance fields
.field public final length:B

.field public final tagType:B

.field public final value:[B


# direct methods
.method constructor <init>(BB[B)V
    .registers 4

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-byte p1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->tagType:B

    .line 70
    iput-byte p2, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    .line 71
    iput-object p3, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->value:[B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 55
    :cond_4
    instance-of v1, p1, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 56
    :cond_a
    check-cast p1, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;

    .line 57
    iget-byte v1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->tagType:B

    iget-byte v3, p1, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->tagType:B

    if-ne v1, v3, :cond_23

    iget-byte v1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    iget-byte v3, p1, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    if-ne v1, v3, :cond_23

    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->value:[B

    iget-object p1, p1, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->value:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_23

    return v0

    :cond_23
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 63
    iget-byte v0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->tagType:B

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    iget-byte v1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 64
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->value:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Tlv[tagType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->tagType:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->tagType:B

    invoke-static {v1}, Lcom/android/server/uwb/util/UwbUtil;->toHexString(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") , length: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", value: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->value:[B

    .line 77
    invoke-static {p0}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
