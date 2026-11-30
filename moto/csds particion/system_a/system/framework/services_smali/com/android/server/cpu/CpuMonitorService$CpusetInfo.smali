.class final Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;
.super Ljava/lang/Object;
.source "CpuMonitorService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/cpu/CpuMonitorService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CpusetInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;
    }
.end annotation


# instance fields
.field public final cpuset:I

.field private mLatestCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mSnapshotsByUptime:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(I)V
    .registers 3
    .param p1, "cpuset"    # I

    .line 526
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 527
    iput p1, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->cpuset:I

    .line 528
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    .line 529
    return-void
.end method

.method private getCumulativeAvgAvailabilityPercent(J)I
    .registers 14
    .param p1, "earliestUptimeMillis"    # J

    .line 594
    const-wide/16 v0, 0x0

    .line 595
    .local v0, "totalAvailableCpuFreqKHz":J
    const-wide/16 v2, 0x0

    .line 596
    .local v2, "totalOnlineMaxCpuFreqKHz":J
    const/4 v4, 0x0

    .line 597
    .local v4, "totalAccountedSnapshots":I
    const-wide v5, 0x7fffffffffffffffL

    .line 598
    .local v5, "earliestSeenUptimeMillis":J
    iget-object v7, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    invoke-virtual {v7}, Landroid/util/LongSparseArray;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    .local v7, "i":I
    :goto_12
    if-ltz v7, :cond_30

    .line 599
    iget-object v8, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    invoke-virtual {v8, v7}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;

    .line 600
    .local v8, "snapshot":Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;
    iget-wide v5, v8, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->uptimeMillis:J

    .line 601
    iget-wide v9, v8, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->uptimeMillis:J

    cmp-long v9, v9, p1

    if-gtz v9, :cond_25

    .line 602
    goto :goto_30

    .line 604
    :cond_25
    add-int/lit8 v4, v4, 0x1

    .line 605
    iget-wide v9, v8, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->totalNormalizedAvailableCpuFreqKHz:J

    add-long/2addr v0, v9

    .line 606
    iget-wide v9, v8, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->totalOnlineMaxCpuFreqKHz:J

    add-long/2addr v2, v9

    .line 598
    .end local v8    # "snapshot":Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;
    add-int/lit8 v7, v7, -0x1

    goto :goto_12

    .line 614
    .end local v7    # "i":I
    :cond_30
    :goto_30
    cmp-long v7, v5, p1

    if-gtz v7, :cond_37

    const/4 v7, 0x2

    if-ge v4, v7, :cond_38

    :cond_37
    goto :goto_40

    .line 617
    :cond_38
    long-to-double v7, v0

    const-wide/high16 v9, 0x4059000000000000L    # 100.0

    mul-double/2addr v7, v9

    long-to-double v9, v2

    div-double/2addr v7, v9

    double-to-int v7, v7

    return v7

    .line 615
    :goto_40
    const/4 v7, -0x1

    return v7
.end method


# virtual methods
.method public appendCpuInfo(JLcom/android/server/cpu/CpuInfoReader$CpuInfo;)V
    .registers 11
    .param p1, "uptimeMillis"    # J
    .param p3, "cpuInfo"    # Lcom/android/server/cpu/CpuInfoReader$CpuInfo;

    .line 532
    iget v0, p3, Lcom/android/server/cpu/CpuInfoReader$CpuInfo;->cpusetCategories:I

    iget v1, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->cpuset:I

    invoke-static {v0, v1}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$smcontainsCpuset(II)Z

    move-result v0

    if-nez v0, :cond_b

    .line 533
    return-void

    .line 535
    :cond_b
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;

    .line 536
    .local v0, "currentSnapshot":Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;
    if-nez v0, :cond_43

    .line 537
    new-instance v1, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;

    invoke-direct {v1, p1, p2}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;-><init>(J)V

    move-object v0, v1

    .line 538
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    invoke-virtual {v1, p1, p2, v0}, Landroid/util/LongSparseArray;->append(JLjava/lang/Object;)V

    .line 539
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    nop

    if-lez v1, :cond_43

    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    .line 540
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;

    iget-wide v3, v1, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->uptimeMillis:J

    sub-long v3, p1, v3

    invoke-static {}, Lcom/android/server/cpu/CpuMonitorService;->-$$Nest$sfgetCACHE_DURATION_MILLISECONDS()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-lez v1, :cond_43

    .line 542
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    invoke-virtual {v1, v2}, Landroid/util/LongSparseArray;->removeAt(I)V

    .line 545
    :cond_43
    invoke-virtual {v0, p3}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->appendCpuInfo(Lcom/android/server/cpu/CpuInfoReader$CpuInfo;)V

    .line 546
    return-void
.end method

.method public clear()V
    .registers 2

    .line 621
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mLatestCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;

    .line 622
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->clear()V

    .line 623
    return-void
.end method

.method public getLatestCpuAvailabilityInfo()Lcom/android/server/cpu/CpuAvailabilityInfo;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 550
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mLatestCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;

    return-object v0
.end method

.method public getPrevCpuAvailabilityPercent()I
    .registers 4

    .line 586
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    .line 587
    .local v0, "numSnapshots":I
    const/4 v1, 0x2

    if-ge v0, v1, :cond_b

    .line 588
    const/4 v1, -0x1

    return v1

    .line 590
    :cond_b
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    add-int/lit8 v2, v0, -0x2

    invoke-virtual {v1, v2}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;

    invoke-virtual {v1}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->getAverageAvailableCpuFreqPercent()I

    move-result v1

    return v1
.end method

.method public populateLatestCpuAvailabilityInfo(JJ)V
    .registers 19
    .param p1, "currentUptimeMillis"    # J
    .param p3, "latestAvailabilityDurationMillis"    # J

    .line 555
    move-object v0, p0

    iget-object v1, v0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    .line 556
    .local v1, "numSnapshots":I
    const/4 v2, 0x0

    if-nez v1, :cond_d

    .line 557
    iput-object v2, v0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mLatestCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;

    .line 558
    return-void

    .line 560
    :cond_d
    iget-object v3, v0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    add-int/lit8 v4, v1, -0x1

    invoke-virtual {v3, v4}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;

    .line 561
    .local v3, "latestSnapshot":Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;
    iget-wide v4, v3, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->uptimeMillis:J

    cmp-long v4, v4, p1

    if-eqz v4, :cond_35

    .line 565
    sget-boolean v4, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v4, :cond_32

    .line 566
    sget-object v4, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    iget v5, v0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->cpuset:I

    .line 567
    invoke-static {v5}, Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;->toCpusetString(I)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 566
    const-string v6, "Skipping stale CPU availability information for cpuset %s"

    invoke-static {v4, v6, v5}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 569
    :cond_32
    iput-object v2, v0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mLatestCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;

    .line 570
    return-void

    .line 573
    :cond_35
    iget-object v2, v0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mLatestCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;

    if-eqz v2, :cond_44

    iget-object v2, v0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mLatestCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;

    iget-wide v4, v2, Lcom/android/server/cpu/CpuAvailabilityInfo;->dataTimestampUptimeMillis:J

    iget-wide v6, v3, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->uptimeMillis:J

    cmp-long v2, v4, v6

    if-nez v2, :cond_44

    .line 576
    return-void

    .line 578
    :cond_44
    sub-long v12, p1, p3

    .line 579
    .local v12, "earliestUptimeMillis":J
    new-instance v2, Lcom/android/server/cpu/CpuAvailabilityInfo;

    iget v5, v0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->cpuset:I

    iget-wide v6, v3, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->uptimeMillis:J

    .line 580
    invoke-virtual {v3}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo$Snapshot;->getAverageAvailableCpuFreqPercent()I

    move-result v8

    .line 581
    invoke-direct {p0, v12, v13}, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->getCumulativeAvgAvailabilityPercent(J)I

    move-result v9

    move-object v4, v2

    move-wide/from16 v10, p3

    invoke-direct/range {v4 .. v11}, Lcom/android/server/cpu/CpuAvailabilityInfo;-><init>(IJIIJ)V

    iput-object v2, v0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mLatestCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;

    .line 583
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 627
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CpusetInfo{cpuset = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->cpuset:I

    invoke-static {v1}, Lcom/android/server/cpu/CpuAvailabilityMonitoringConfig;->toCpusetString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSnapshotsByUptime = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mSnapshotsByUptime:Landroid/util/LongSparseArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mLatestCpuAvailabilityInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService$CpusetInfo;->mLatestCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
