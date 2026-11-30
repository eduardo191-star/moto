.class final Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;
.super Ljava/lang/Object;
.source "WifiHealthMonitor.java"


# instance fields
.field private mOsBuildVersion:Ljava/lang/String;

.field private mWifiDriverVersion:Ljava/lang/String;

.field private mWifiFirmwareVersion:Ljava/lang/String;

.field private mWifiStackVersion:J


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;)V
    .registers 5

    .line 693
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 694
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getOsBuildVersion()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mOsBuildVersion:Ljava/lang/String;

    .line 695
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getWifiStackVersion()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiStackVersion:J

    .line 696
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getWifiDriverVersion()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiDriverVersion:Ljava/lang/String;

    .line 697
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getWifiFirmwareVersion()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiFirmwareVersion:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 687
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 688
    iput-object p2, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mOsBuildVersion:Ljava/lang/String;

    .line 689
    iput-wide p3, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiStackVersion:J

    .line 690
    iput-object p5, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiDriverVersion:Ljava/lang/String;

    .line 691
    iput-object p6, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiFirmwareVersion:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 716
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 722
    :cond_a
    check-cast p1, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;

    .line 723
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mOsBuildVersion:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getOsBuildVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-wide v3, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiStackVersion:J

    .line 724
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getWifiStackVersion()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-nez v1, :cond_3b

    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiDriverVersion:Ljava/lang/String;

    .line 725
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getWifiDriverVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiFirmwareVersion:Ljava/lang/String;

    .line 726
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->getWifiFirmwareVersion()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3b

    return v0

    :cond_3b
    return v2
.end method

.method getOsBuildVersion()Ljava/lang/String;
    .registers 1

    .line 700
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mOsBuildVersion:Ljava/lang/String;

    return-object p0
.end method

.method getWifiDriverVersion()Ljava/lang/String;
    .registers 1

    .line 706
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiDriverVersion:Ljava/lang/String;

    return-object p0
.end method

.method getWifiFirmwareVersion()Ljava/lang/String;
    .registers 1

    .line 709
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiFirmwareVersion:Ljava/lang/String;

    return-object p0
.end method

.method getWifiStackVersion()J
    .registers 3

    .line 703
    iget-wide v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiStackVersion:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 730
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OS build version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 732
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mOsBuildVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 733
    const-string v1, " Wifi stack version: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 734
    iget-wide v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiStackVersion:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 735
    const-string v1, " Wifi driver version: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 736
    iget-object v1, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiDriverVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 737
    const-string v1, " Wifi firmware version: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 738
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$WifiSoftwareBuildInfo;->mWifiFirmwareVersion:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 739
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
