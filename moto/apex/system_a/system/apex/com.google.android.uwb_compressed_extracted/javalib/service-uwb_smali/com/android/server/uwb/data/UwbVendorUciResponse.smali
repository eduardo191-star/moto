.class public Lcom/android/server/uwb/data/UwbVendorUciResponse;
.super Ljava/lang/Object;
.source "UwbVendorUciResponse.java"


# instance fields
.field public gid:I

.field public oid:I

.field public payload:[B

.field public status:B


# direct methods
.method public constructor <init>(BII[B)V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-byte p1, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->status:B

    .line 29
    iput p2, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->gid:I

    .line 30
    iput p3, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->oid:I

    .line 31
    iput-object p4, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->payload:[B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 37
    :cond_4
    instance-of v1, p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 38
    :cond_a
    check-cast p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;

    .line 39
    iget-byte v1, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->status:B

    iget-byte v3, p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;->status:B

    if-ne v1, v3, :cond_29

    iget v1, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->gid:I

    iget v3, p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;->gid:I

    if-ne v1, v3, :cond_29

    iget v1, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->oid:I

    iget v3, p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;->oid:I

    if-ne v1, v3, :cond_29

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->payload:[B

    iget-object p1, p1, Lcom/android/server/uwb/data/UwbVendorUciResponse;->payload:[B

    .line 40
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_29

    return v0

    :cond_29
    return v2
.end method

.method public hashCode()I
    .registers 4

    .line 45
    iget-byte v0, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->status:B

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->gid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->oid:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->payload:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbVendorUciResponse{status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->status:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", gid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->gid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", oid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->oid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", payload="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbVendorUciResponse;->payload:[B

    .line 54
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
