.class Lcom/android/server/wifi/WifiShellCommand$2;
.super Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;
.source "WifiShellCommand.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 265
    invoke-direct {p0}, Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectivityReportAvailable(Landroid/net/ConnectivityDiagnosticsManager$ConnectivityReport;)V
    .registers 2

    .line 269
    const-string p0, "ShellCommand"

    const-string p1, "ConnectivityDiagnosticsCallback onConnectivityReportAvailable"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDataStallSuspected(Landroid/net/ConnectivityDiagnosticsManager$DataStallReport;)V
    .registers 2

    .line 275
    const-string p0, "ShellCommand"

    const-string p1, "ConnectivityDiagnosticsCallback onDataStallSuspected"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onNetworkConnectivityReported(Landroid/net/Network;Z)V
    .registers 3

    .line 281
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "ConnectivityDiagnosticsCallback onNetworkConnectivityReported hasConnectivity="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellCommand"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
