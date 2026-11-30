.class public Lcom/android/server/wifi/WifiNetworkAgent;
.super Landroid/net/NetworkAgent;
.source "WifiNetworkAgent.java"


# instance fields
.field private final mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

.field private mCurrentNetworkCapabilities:Landroid/net/NetworkCapabilities;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Lcom/android/server/wifi/WifiNetworkAgent$Callback;)V
    .registers 17

    .line 79
    const-string v3, "WifiNetworkAgent"

    const/16 v6, 0x3c

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v0 .. v8}, Landroid/net/NetworkAgent;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;ILandroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;)V

    .line 80
    iput-object p3, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCurrentNetworkCapabilities:Landroid/net/NetworkCapabilities;

    move-object/from16 p1, p7

    .line 81
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    .line 82
    invoke-virtual {p0}, Landroid/net/NetworkAgent;->register()Landroid/net/Network;

    return-void
.end method


# virtual methods
.method public getCallback()Lcom/android/server/wifi/WifiNetworkAgent$Callback;
    .registers 1

    .line 138
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    return-object p0
.end method

.method public getCurrentNetworkCapabilities()Landroid/net/NetworkCapabilities;
    .registers 1

    .line 149
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCurrentNetworkCapabilities:Landroid/net/NetworkCapabilities;

    return-object p0
.end method

.method public onAddKeepalivePacketFilter(ILandroid/net/KeepalivePacketData;)V
    .registers 3

    .line 113
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkAgent$Callback;->onAddKeepalivePacketFilter(ILandroid/net/KeepalivePacketData;)V

    return-void
.end method

.method public onAutomaticReconnectDisabled()V
    .registers 1

    .line 128
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    invoke-interface {p0}, Lcom/android/server/wifi/WifiNetworkAgent$Callback;->onAutomaticReconnectDisabled()V

    return-void
.end method

.method public onDscpPolicyStatusUpdated(II)V
    .registers 3

    .line 133
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkAgent$Callback;->onDscpPolicyStatusUpdated(II)V

    return-void
.end method

.method public onNetworkUnwanted()V
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    invoke-interface {p0}, Lcom/android/server/wifi/WifiNetworkAgent$Callback;->onNetworkUnwanted()V

    return-void
.end method

.method public onRemoveKeepalivePacketFilter(I)V
    .registers 2

    .line 118
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNetworkAgent$Callback;->onRemoveKeepalivePacketFilter(I)V

    return-void
.end method

.method public onSaveAcceptUnvalidated(Z)V
    .registers 2

    .line 97
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNetworkAgent$Callback;->onSaveAcceptUnvalidated(Z)V

    return-void
.end method

.method public onSignalStrengthThresholdsUpdated([I)V
    .registers 2

    .line 123
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNetworkAgent$Callback;->onSignalStrengthThresholdsUpdated([I)V

    return-void
.end method

.method public onStartSocketKeepalive(ILjava/time/Duration;Landroid/net/KeepalivePacketData;)V
    .registers 4

    .line 103
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiNetworkAgent$Callback;->onStartSocketKeepalive(ILjava/time/Duration;Landroid/net/KeepalivePacketData;)V

    return-void
.end method

.method public onStopSocketKeepalive(I)V
    .registers 2

    .line 108
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNetworkAgent$Callback;->onStopSocketKeepalive(I)V

    return-void
.end method

.method public onValidationStatus(ILandroid/net/Uri;)V
    .registers 3

    .line 92
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCallback:Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkAgent$Callback;->onValidationStatus(ILandroid/net/Uri;)V

    return-void
.end method

.method public sendNetworkCapabilitiesAndCache(Landroid/net/NetworkCapabilities;)V
    .registers 2

    .line 143
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkAgent;->mCurrentNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 144
    invoke-super {p0, p1}, Landroid/net/NetworkAgent;->sendNetworkCapabilities(Landroid/net/NetworkCapabilities;)V

    return-void
.end method
