.class public Lcom/android/server/uwb/data/UwbConfigStatusData;
.super Ljava/lang/Object;
.source "UwbConfigStatusData.java"


# instance fields
.field public final cgfStatus:[B

.field public final length:I

.field public final status:I


# direct methods
.method public constructor <init>(II[B)V
    .registers 4

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lcom/android/server/uwb/data/UwbConfigStatusData;->status:I

    .line 27
    iput p2, p0, Lcom/android/server/uwb/data/UwbConfigStatusData;->length:I

    .line 28
    iput-object p3, p0, Lcom/android/server/uwb/data/UwbConfigStatusData;->cgfStatus:[B

    return-void
.end method


# virtual methods
.method public getCfgStatus()[B
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbConfigStatusData;->cgfStatus:[B

    return-object p0
.end method

.method public getLength()I
    .registers 1

    .line 36
    iget p0, p0, Lcom/android/server/uwb/data/UwbConfigStatusData;->length:I

    return p0
.end method

.method public getStatus()I
    .registers 1

    .line 32
    iget p0, p0, Lcom/android/server/uwb/data/UwbConfigStatusData;->status:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbConfigStatusData {  status = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/data/UwbConfigStatusData;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbConfigStatusData;->length:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tlvs = ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbConfigStatusData;->cgfStatus:[B

    .line 48
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "] }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
