.class public Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculator;
.super Ljava/lang/Object;
.source "IpSecPacketLossDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PacketLossCalculator"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 634
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPacketLossRatePercentage(Landroid/net/IpSecTransformState;Landroid/net/IpSecTransformState;IIILjava/lang/String;)Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;
    .registers 13

    .line 668
    const-string p0, "oldState"

    invoke-static {p0, p1, p6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$smlogVIpSecTransform(Ljava/lang/String;Landroid/net/IpSecTransformState;Ljava/lang/String;)V

    .line 669
    const-string p0, "newState"

    invoke-static {p0, p2, p6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$smlogVIpSecTransform(Ljava/lang/String;Landroid/net/IpSecTransformState;Ljava/lang/String;)V

    .line 671
    invoke-virtual {p2}, Landroid/net/IpSecTransformState;->getRxHighestSequenceNumber()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/net/IpSecTransformState;->getRxHighestSequenceNumber()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 673
    invoke-virtual {p2}, Landroid/net/IpSecTransformState;->getTimestampMillis()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/net/IpSecTransformState;->getTimestampMillis()J

    move-result-wide p0

    sub-long/2addr v2, p0

    .line 677
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    int-to-long v4, p5

    invoke-virtual {p0, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p0

    cmp-long p0, v2, p0

    if-lez p0, :cond_2c

    .line 678
    invoke-static {}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->packetsTooOld()Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    move-result-object p0

    return-object p0

    :cond_2c
    int-to-long p0, p4

    cmp-long p0, v0, p0

    if-gez p0, :cond_36

    .line 684
    invoke-static {}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->seqDiffTooSmall()Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    move-result-object p0

    return-object p0

    :cond_36
    const-wide/16 p0, 0x1000

    .line 688
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    .line 689
    invoke-static {p2, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$smgetRecentPacketCntInReplayWindow(Landroid/net/IpSecTransformState;I)I

    move-result p1

    .line 690
    invoke-static {}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p2

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, " expectedPktCnt: "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, " actualPktCnt: "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p2, p4}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor;->logV(Ljava/lang/String;Ljava/lang/String;)V

    mul-int/lit8 p1, p1, 0x64

    .line 697
    div-int/2addr p1, p0

    rsub-int/lit8 p0, p1, 0x64

    .line 701
    invoke-static {v2, v3, p3, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$smisUnusualSeqNumLeap(JIJ)Z

    move-result p1

    if-eqz p1, :cond_74

    .line 704
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->unusualSeqNumLeap(I)Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    move-result-object p0

    return-object p0

    .line 705
    :cond_74
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;->valid(I)Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$PacketLossCalculationResult;

    move-result-object p0

    return-object p0
.end method
