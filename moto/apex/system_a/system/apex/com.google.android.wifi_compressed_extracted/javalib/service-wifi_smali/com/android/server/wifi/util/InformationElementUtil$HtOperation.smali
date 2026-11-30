.class public Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private mPresent:Z

.field private mSecondChannelOffset:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 490
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 492
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->mPresent:Z

    .line 493
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->mSecondChannelOffset:I

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 4

    .line 543
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0x3d

    if-ne v0, v1, :cond_22

    .line 546
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/16 v1, 0x16

    if-lt v0, v1, :cond_19

    const/4 v0, 0x1

    .line 549
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->mPresent:Z

    .line 550
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte p1, p1, v0

    and-int/lit8 p1, p1, 0x3

    iput p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->mSecondChannelOffset:I

    return-void

    .line 547
    :cond_19
    iget-object p0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length p0, p0

    const-string p1, "Invalid HT_OPERATION len: "

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void

    .line 544
    :cond_22
    const-string p0, "Element id is not HT_OPERATION, : "

    iget p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method

.method public getCenterFreq0(I)I
    .registers 4

    .line 523
    iget v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->mSecondChannelOffset:I

    if-eqz v0, :cond_27

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    add-int/lit8 p1, p1, 0xa

    return p1

    :cond_a
    const/4 v1, 0x3

    if-ne v0, v1, :cond_10

    add-int/lit8 p1, p1, -0xa

    return p1

    .line 530
    :cond_10
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Error on secondChannelOffset: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->mSecondChannelOffset:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HtOperation"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_27
    return p1
.end method

.method public getChannelWidth()I
    .registers 1

    .line 509
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->mSecondChannelOffset:I

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isPresent()Z
    .registers 1

    .line 499
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtOperation;->mPresent:Z

    return p0
.end method
