.class final Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;
.super Ljava/lang/Object;
.source "WifiHealthMonitor.java"


# instance fields
.field private mLastScanTimeMs:J

.field private mNumBssidLastScan2g:I

.field private mNumBssidLastScanAbove2g:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;)V
    .registers 4

    .line 973
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 974
    iput-wide v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mLastScanTimeMs:J

    return-void
.end method


# virtual methods
.method clear()V
    .registers 3

    const-wide/16 v0, -0x1

    .line 1007
    iput-wide v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mLastScanTimeMs:J

    const/4 v0, 0x0

    .line 1008
    iput v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScan2g:I

    .line 1009
    iput v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScanAbove2g:I

    return-void
.end method

.method copy(Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;)V
    .registers 4

    .line 978
    iget-wide v0, p1, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mLastScanTimeMs:J

    iput-wide v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mLastScanTimeMs:J

    .line 979
    iget v0, p1, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScan2g:I

    iput v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScan2g:I

    .line 980
    iget p1, p1, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScanAbove2g:I

    iput p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScanAbove2g:I

    return-void
.end method

.method getLastScanTimeMs()J
    .registers 3

    .line 992
    iget-wide v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mLastScanTimeMs:J

    return-wide v0
.end method

.method getNumBssidLastScan2g()I
    .registers 1

    .line 995
    iget p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScan2g:I

    return p0
.end method

.method getNumBssidLastScanAbove2g()I
    .registers 1

    .line 998
    iget p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScanAbove2g:I

    return p0
.end method

.method incrementNumBssidLastScan2g()V
    .registers 2

    .line 1001
    iget v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScan2g:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScan2g:I

    return-void
.end method

.method incrementNumBssidLastScanAbove2g()V
    .registers 2

    .line 1004
    iget v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScanAbove2g:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScanAbove2g:I

    return-void
.end method

.method setLastScanTimeMs(J)V
    .registers 3

    .line 983
    iput-wide p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mLastScanTimeMs:J

    return-void
.end method

.method setNumBssidLastScan2g(I)V
    .registers 2

    .line 986
    iput p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScan2g:I

    return-void
.end method

.method setNumBssidLastScanAbove2g(I)V
    .registers 2

    .line 989
    iput p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScanAbove2g:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1013
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "last scan time: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1015
    iget-wide v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mLastScanTimeMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1016
    const-string v1, " APs found at 2G: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1017
    iget v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScan2g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1018
    const-string v1, " APs found above 2g: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1019
    iget p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanStats;->mNumBssidLastScanAbove2g:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1020
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
