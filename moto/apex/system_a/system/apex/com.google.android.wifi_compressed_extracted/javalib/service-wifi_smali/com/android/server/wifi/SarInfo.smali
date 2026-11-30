.class public Lcom/android/server/wifi/SarInfo;
.super Ljava/lang/Object;
.source "SarInfo.java"


# instance fields
.field public attemptedSarScenario:I

.field public isEarPieceActive:Z

.field public isVoiceCall:Z

.field public isWifiClientEnabled:Z

.field public isWifiSapEnabled:Z

.field public isWifiScanOnlyEnabled:Z

.field private mAllWifiDisabled:Z

.field private mLastReportedIsEarPieceActive:Z

.field private mLastReportedIsVoiceCall:Z

.field private mLastReportedIsWifiSapEnabled:Z

.field private mLastReportedScenario:I

.field private mLastReportedScenarioTs:J

.field public sarSapSupported:Z

.field public sarVoiceCallSupported:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiClientEnabled:Z

    .line 61
    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    .line 62
    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiScanOnlyEnabled:Z

    .line 63
    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    .line 64
    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    const/4 v1, -0x1

    .line 65
    iput v1, p0, Lcom/android/server/wifi/SarInfo;->attemptedSarScenario:I

    const/4 v1, 0x1

    .line 67
    iput-boolean v1, p0, Lcom/android/server/wifi/SarInfo;->mAllWifiDisabled:Z

    .line 70
    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsWifiSapEnabled:Z

    .line 71
    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsVoiceCall:Z

    .line 72
    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsEarPieceActive:Z

    const/4 v0, -0x2

    .line 73
    iput v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedScenario:I

    const-wide/16 v0, 0x0

    .line 74
    iput-wide v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedScenarioTs:J

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    .line 156
    const-string p1, "Dump of SarInfo"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 157
    const-string p1, "Current values:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 158
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "    Voice Call state is: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 159
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "    Wifi Client state is: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiClientEnabled:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 160
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "    Wifi Soft AP state is: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 161
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "    Wifi ScanOnly state is: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiScanOnlyEnabled:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 162
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "    Earpiece state is : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 163
    const-string p1, "Last reported values:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 164
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "    Soft AP state is: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsWifiSapEnabled:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 165
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsVoiceCall:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 166
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "    Earpiece state is: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsEarPieceActive:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 167
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Last reported scenario: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedScenario:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 168
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Reported "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedScenarioTs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " seconds ago"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public reportingSuccessful()V
    .registers 3

    .line 113
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsWifiSapEnabled:Z

    .line 114
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsVoiceCall:Z

    .line 115
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsEarPieceActive:Z

    .line 116
    iget v0, p0, Lcom/android/server/wifi/SarInfo;->attemptedSarScenario:I

    iput v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedScenario:I

    .line 117
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedScenarioTs:J

    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->mAllWifiDisabled:Z

    return-void
.end method

.method public resetSarScenarioNeeded()Z
    .registers 2

    const/4 v0, -0x1

    .line 129
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SarInfo;->setSarScenarioNeeded(I)Z

    move-result p0

    return p0
.end method

.method public setSarScenarioNeeded(I)Z
    .registers 3

    .line 143
    iput p1, p0, Lcom/android/server/wifi/SarInfo;->attemptedSarScenario:I

    .line 145
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->mAllWifiDisabled:Z

    if-nez v0, :cond_d

    iget p0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedScenario:I

    if-eq p0, p1, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    return p0

    :cond_d
    :goto_d
    const/4 p0, 0x1

    return p0
.end method

.method public shouldReport()Z
    .registers 5

    .line 91
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiClientEnabled:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_11

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiScanOnlyEnabled:Z

    if-nez v0, :cond_11

    .line 92
    iput-boolean v2, p0, Lcom/android/server/wifi/SarInfo;->mAllWifiDisabled:Z

    return v1

    .line 97
    :cond_11
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->mAllWifiDisabled:Z

    if-eqz v0, :cond_16

    return v2

    .line 102
    :cond_16
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    iget-boolean v3, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsWifiSapEnabled:Z

    if-ne v0, v3, :cond_2a

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    iget-boolean v3, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsVoiceCall:Z

    if-ne v0, v3, :cond_2a

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    iget-boolean p0, p0, Lcom/android/server/wifi/SarInfo;->mLastReportedIsEarPieceActive:Z

    if-eq v0, p0, :cond_29

    goto :goto_2a

    :cond_29
    return v1

    :cond_2a
    :goto_2a
    return v2
.end method
