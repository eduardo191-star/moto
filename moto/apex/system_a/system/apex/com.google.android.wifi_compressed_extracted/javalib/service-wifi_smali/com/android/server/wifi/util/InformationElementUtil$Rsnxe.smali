.class public Lcom/android/server/wifi/util/InformationElementUtil$Rsnxe;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private mIsRangingFrameProtectionRequired:Z

.field private mIsSecureHeLtfSupported:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 2935
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 4

    if-eqz p1, :cond_29

    .line 2946
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0xf4

    if-eq v0, v1, :cond_9

    goto :goto_29

    .line 2947
    :cond_9
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    .line 2948
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 2947
    invoke-static {p1}, Ljava/util/BitSet;->valueOf(Ljava/nio/ByteBuffer;)Ljava/util/BitSet;

    move-result-object p1

    const/16 v0, 0x8

    .line 2949
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Rsnxe;->mIsSecureHeLtfSupported:Z

    const/16 v0, 0xf

    .line 2950
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$Rsnxe;->mIsRangingFrameProtectionRequired:Z

    :cond_29
    :goto_29
    return-void
.end method

.method public isRangingFrameProtectionRequired()Z
    .registers 1

    .line 2969
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Rsnxe;->mIsRangingFrameProtectionRequired:Z

    return p0
.end method

.method public isSecureHeLtfSupported()Z
    .registers 1

    .line 2960
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Rsnxe;->mIsSecureHeLtfSupported:Z

    return p0
.end method
