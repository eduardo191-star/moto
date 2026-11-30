.class public Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;
.super Ljava/lang/Object;
.source "UwbMulticastListUpdateStatus.java"


# instance fields
.field private mControleeMacAddresses:[B

.field private mControleeUwbAddresses:[Landroid/uwb/UwbAddress;

.field private mNumOfControlees:I

.field private mRemainingSize:I

.field private mSessionId:J

.field private mStatus:[I

.field private mSubSessionId:[J


# direct methods
.method public constructor <init>(JII[B[J[I)V
    .registers 8

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-wide p1, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mSessionId:J

    .line 40
    iput p3, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mRemainingSize:I

    .line 41
    iput p4, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mNumOfControlees:I

    .line 42
    iput-object p5, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mControleeMacAddresses:[B

    .line 43
    iput-object p6, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mSubSessionId:[J

    .line 44
    iput-object p7, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mStatus:[I

    .line 46
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Controlee count: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " mac addresses: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    invoke-static {p5}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 46
    const-string p2, "UwbM*ListUpdateStatus"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p5, :cond_3e

    if-lez p4, :cond_3e

    .line 50
    iget-object p1, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mControleeMacAddresses:[B

    iget p2, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mNumOfControlees:I

    array-length p3, p1

    div-int/2addr p3, p2

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getUwbAddresses([BII)[Landroid/uwb/UwbAddress;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mControleeUwbAddresses:[Landroid/uwb/UwbAddress;

    :cond_3e
    return-void
.end method

.method private static getComputedMacAddress([B)Landroid/uwb/UwbAddress;
    .registers 2

    .line 114
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_f

    .line 115
    invoke-static {p0}, Lcom/android/server/uwb/params/TlvUtil;->getReverseBytes([B)[B

    move-result-object p0

    invoke-static {p0}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p0

    return-object p0

    .line 117
    :cond_f
    invoke-static {p0}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getControleeMacAddresses()[B
    .registers 1

    .line 86
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mControleeMacAddresses:[B

    return-object p0
.end method

.method public getControleeUwbAddresses()[Landroid/uwb/UwbAddress;
    .registers 1

    .line 98
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mControleeUwbAddresses:[Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public getNumOfControlee()I
    .registers 1

    .line 81
    iget p0, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mNumOfControlees:I

    return p0
.end method

.method public getRemainingSize()I
    .registers 1

    .line 77
    iget p0, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mRemainingSize:I

    return p0
.end method

.method public getSessionId()J
    .registers 3

    .line 73
    iget-wide v0, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mSessionId:J

    return-wide v0
.end method

.method public getStatus()[I
    .registers 1

    .line 94
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mStatus:[I

    return-object p0
.end method

.method public getSubSessionId()[J
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mSubSessionId:[J

    return-object p0
.end method

.method public getUwbAddresses([BII)[Landroid/uwb/UwbAddress;
    .registers 7

    .line 58
    new-array p0, p2, [Landroid/uwb/UwbAddress;

    .line 59
    array-length v0, p1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 60
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 61
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    const/4 p1, 0x0

    move v1, p1

    :goto_f
    if-ge v1, p2, :cond_25

    .line 63
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-lt v2, p3, :cond_22

    .line 64
    new-array v2, p3, [B

    .line 65
    invoke-virtual {v0, v2, p1, p3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 66
    invoke-static {v2}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getComputedMacAddress([B)Landroid/uwb/UwbAddress;

    move-result-object v2

    aput-object v2, p0, v1

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_25
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbMulticastListUpdateEvent {  SessionID ="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mSessionId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RemainingSize ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mRemainingSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", NumOfControlee ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mNumOfControlees:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", MacAddress ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mControleeMacAddresses:[B

    .line 107
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", SubSessionId ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mSubSessionId:[J

    .line 108
    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Status ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->mStatus:[I

    .line 109
    invoke-static {p0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
