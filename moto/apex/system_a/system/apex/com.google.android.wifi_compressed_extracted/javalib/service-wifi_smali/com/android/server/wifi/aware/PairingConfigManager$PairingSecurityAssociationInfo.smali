.class public Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;
.super Ljava/lang/Object;
.source "PairingConfigManager.java"


# instance fields
.field public final mAkm:I

.field public final mCipherSuite:I

.field public final mLocalNik:[B

.field public final mNpk:[B

.field public final mPeerNik:[B


# direct methods
.method public constructor <init>([B[B[BII)V
    .registers 6

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mPeerNik:[B

    .line 72
    iput-object p3, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mNpk:[B

    .line 73
    iput p4, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mAkm:I

    .line 74
    iput-object p2, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mLocalNik:[B

    .line 75
    iput p5, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mCipherSuite:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 81
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 82
    :cond_a
    check-cast p1, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;

    .line 83
    iget-object v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mPeerNik:[B

    iget-object v3, p1, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mPeerNik:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_37

    iget-object v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mNpk:[B

    iget-object v3, p1, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mNpk:[B

    .line 84
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_37

    iget v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mAkm:I

    iget v3, p1, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mAkm:I

    if-ne v1, v3, :cond_37

    iget-object v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mLocalNik:[B

    iget-object v3, p1, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mLocalNik:[B

    .line 86
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_37

    iget p0, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mCipherSuite:I

    iget p1, p1, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mCipherSuite:I

    if-ne p0, p1, :cond_37

    return v0

    :cond_37
    return v2
.end method

.method public hashCode()I
    .registers 5

    .line 92
    iget-object v0, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mPeerNik:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mNpk:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mAkm:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mLocalNik:[B

    .line 93
    invoke-static {v3}, Ljava/util/Arrays;->hashCode([B)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p0, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mCipherSuite:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 92
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PairingSecurityAssociationInfo{mPeerNik="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 101
    iget-object v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mPeerNik:[B

    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    .line 102
    const-string v1, ", mNpk="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    iget-object v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mNpk:[B

    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    .line 104
    const-string v1, ", mAkm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    iget v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mAkm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 106
    const-string v1, ", mLocalNik="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    iget-object v1, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mLocalNik:[B

    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    .line 108
    const-string v1, ", mCipherSuite="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    iget p0, p0, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;->mCipherSuite:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 110
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
