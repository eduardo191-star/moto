.class Lcom/android/server/wifi/WifiShellCommand$1;
.super Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;
.source "WifiShellCommand.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 252
    invoke-direct {p0}, Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnectionStatus(Landroid/net/wifi/WifiNetworkSpecifier;ZI)V
    .registers 5

    .line 257
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "LocalOnlyDisconnectionStatusListener: SSID="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " isTriggeredByUser="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " reason="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShellCommand"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
