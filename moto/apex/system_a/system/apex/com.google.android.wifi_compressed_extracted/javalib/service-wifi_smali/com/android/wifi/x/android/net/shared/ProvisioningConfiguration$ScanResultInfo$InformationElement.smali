.class public Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;
.super Ljava/lang/Object;
.source "ProvisioningConfiguration.java"


# instance fields
.field private final mId:I

.field private final mPayload:[B


# direct methods
.method public constructor <init>(ILjava/nio/ByteBuffer;)V
    .registers 3

    .line 347
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 348
    iput p1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mId:I

    .line 349
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;->-$$Nest$smconvertToByteArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mPayload:[B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 370
    :cond_4
    instance-of v1, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 371
    :cond_a
    check-cast p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;

    .line 372
    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mId:I

    iget v3, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mId:I

    if-ne v1, v3, :cond_1d

    iget-object p0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mPayload:[B

    iget-object p1, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mPayload:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 377
    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mPayload:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toStableParcelable()Lcom/android/wifi/x/android/net/InformationElementParcelable;
    .registers 3

    .line 389
    new-instance v0, Lcom/android/wifi/x/android/net/InformationElementParcelable;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/InformationElementParcelable;-><init>()V

    .line 390
    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mId:I

    iput v1, v0, Lcom/android/wifi/x/android/net/InformationElementParcelable;->id:I

    .line 391
    iget-object p0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mPayload:[B

    if-eqz p0, :cond_14

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    iput-object p0, v0, Lcom/android/wifi/x/android/net/InformationElementParcelable;->payload:[B

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 382
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo$InformationElement;->mPayload:[B

    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
