.class public Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;
.super Ljava/lang/Object;
.source "IpSecPacketLossDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PacketLossCalculationResult"
.end annotation


# instance fields
.field private final mPacketLossRatePercent:I

.field private final mResultType:I


# direct methods
.method private constructor <init>(II)V
    .registers 3

    .line 828
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 829
    iput p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mResultType:I

    .line 830
    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mPacketLossRatePercent:I

    return-void
.end method

.method public static packetsTooOld()Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;
    .registers 3

    .line 846
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    const/4 v1, 0x4

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;-><init>(II)V

    return-object v0
.end method

.method public static seqDiffTooSmall()Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;
    .registers 3

    .line 840
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    const/4 v1, 0x1

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;-><init>(II)V

    return-object v0
.end method

.method public static unusualSeqNumLeap(I)Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;
    .registers 3

    .line 858
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;-><init>(II)V

    return-object v0
.end method

.method public static valid(I)Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;
    .registers 3

    .line 835
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 877
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 881
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    .line 882
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mResultType:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mResultType:I

    if-ne v0, v2, :cond_16

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mPacketLossRatePercent:I

    iget p1, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mPacketLossRatePercent:I

    if-ne p0, p1, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    return v1
.end method

.method public getPacketLossRatePercent()I
    .registers 1

    .line 867
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mPacketLossRatePercent:I

    return p0
.end method

.method public getResultType()I
    .registers 1

    .line 863
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mResultType:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 872
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mResultType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mPacketLossRatePercent:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 888
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mResultType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mResultType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " | mPacketLossRatePercent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->mPacketLossRatePercent:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
