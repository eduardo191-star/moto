.class Lcom/android/server/wifi/WifiShellCommand$4;
.super Landroid/net/wifi/IPnoScanResultsCallback$Stub;
.source "WifiShellCommand.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 2

    .line 938
    invoke-direct {p0}, Landroid/net/wifi/IPnoScanResultsCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onRegisterFailed(I)V
    .registers 3

    .line 953
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "PNO scan request register failed reason="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellCommand"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRegisterSuccess()V
    .registers 2

    .line 948
    const-string p0, "ShellCommand"

    const-string v0, "PNO scan request register success"

    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRemoved(I)V
    .registers 3

    .line 958
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "PNO scan request callback removed reason="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellCommand"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onScanResultsAvailable(Ljava/util/List;)V
    .registers 3

    .line 941
    const-string p0, "PNO scan results available:"

    const-string v0, "ShellCommand"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 942
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/ScanResult;

    .line 943
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    :cond_23
    return-void
.end method
