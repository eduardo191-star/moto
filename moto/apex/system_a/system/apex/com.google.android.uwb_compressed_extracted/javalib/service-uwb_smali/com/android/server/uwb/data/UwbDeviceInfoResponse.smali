.class public Lcom/android/server/uwb/data/UwbDeviceInfoResponse;
.super Ljava/lang/Object;
.source "UwbDeviceInfoResponse.java"


# instance fields
.field public mMacVersion:I

.field public mPhyVersion:I

.field public mStatusCode:I

.field public mUciTestVersion:I

.field public mUciVersion:I

.field public mVendorSpecInfo:[B


# direct methods
.method public constructor <init>(IIIII[B)V
    .registers 7

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mStatusCode:I

    .line 40
    iput p2, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciVersion:I

    .line 41
    iput p3, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mMacVersion:I

    .line 42
    iput p4, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mPhyVersion:I

    .line 43
    iput p5, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciTestVersion:I

    .line 44
    iput-object p6, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mVendorSpecInfo:[B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 50
    :cond_4
    instance-of v1, p1, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 51
    :cond_a
    check-cast p1, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;

    .line 52
    iget v1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mStatusCode:I

    iget v3, p1, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mStatusCode:I

    if-ne v1, v3, :cond_35

    iget v1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciVersion:I

    iget v3, p1, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciVersion:I

    if-ne v1, v3, :cond_35

    iget v1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mMacVersion:I

    iget v3, p1, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mMacVersion:I

    if-ne v1, v3, :cond_35

    iget v1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mPhyVersion:I

    iget v3, p1, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mPhyVersion:I

    if-ne v1, v3, :cond_35

    iget v1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciTestVersion:I

    iget v3, p1, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciTestVersion:I

    if-ne v1, v3, :cond_35

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mVendorSpecInfo:[B

    iget-object p1, p1, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mVendorSpecInfo:[B

    .line 57
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_35

    return v0

    :cond_35
    return v2
.end method

.method public hashCode()I
    .registers 8

    .line 62
    iget v0, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mStatusCode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciVersion:I

    .line 63
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mMacVersion:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mPhyVersion:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciTestVersion:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mVendorSpecInfo:[B

    .line 64
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    .line 62
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbDeviceInfoResponse{statusCode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mStatusCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", uciVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", macVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mMacVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", phyVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mPhyVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", uciTestVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mUciTestVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", vendorSpecInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mVendorSpecInfo:[B

    .line 75
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
