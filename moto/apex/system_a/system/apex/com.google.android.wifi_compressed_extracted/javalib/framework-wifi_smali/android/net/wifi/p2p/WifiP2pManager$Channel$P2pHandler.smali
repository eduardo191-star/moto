.class Landroid/net/wifi/p2p/WifiP2pManager$Channel$P2pHandler;
.super Landroid/os/Handler;
.source "WifiP2pManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/p2p/WifiP2pManager$Channel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "P2pHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/net/wifi/p2p/WifiP2pManager$Channel;


# direct methods
.method constructor blacklist <init>(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/os/Looper;)V
    .registers 3
    .param p1, "this$0"    # Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1845
    iput-object p1, p0, Landroid/net/wifi/p2p/WifiP2pManager$Channel$P2pHandler;->this$0:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    .line 1846
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1847
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1, "message"    # Landroid/os/Message;

    .line 1851
    const/4 v0, 0x0

    .line 1854
    .local v0, "listener":Ljava/lang/Object;
    iget v1, p1, Landroid/os/Message;->what:I

    .line 1861
    iget-object v2, p0, Landroid/net/wifi/p2p/WifiP2pManager$Channel$P2pHandler;->this$0:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    .line 1854
    packed-switch v1, :pswitch_data_1b6

    .line 1861
    :pswitch_8
    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-static {v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mremoveListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_16

    .line 1858
    :pswitch_f
    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-static {v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mgetListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;I)Ljava/lang/Object;

    move-result-object v0

    .line 1859
    nop

    .line 1864
    :goto_16
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch v1, :sswitch_data_1c2

    goto/16 :goto_19d

    .line 2069
    :sswitch_1f
    if-eqz v0, :cond_1b5

    .line 2070
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDirInfoValidationListener;

    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v2, v3, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v3, 0x0

    .line 2071
    :goto_2a
    invoke-interface {v1, v3}, Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDirInfoValidationListener;->onDirInfoValidation(Z)V

    goto/16 :goto_1b5

    .line 2075
    :sswitch_2f
    if-eqz v0, :cond_19d

    .line 2076
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDirInfoValidationListener;

    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 2077
    invoke-interface {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDirInfoValidationListener;->onFailure(I)V

    goto/16 :goto_19d

    .line 2055
    :sswitch_3b
    if-eqz v0, :cond_1b5

    .line 2056
    invoke-static {}, Lcom/android/wifi/x/com/android/wifi/flags/Flags;->wifiDirectR2()Z

    move-result v1

    if-eqz v1, :cond_1b5

    .line 2057
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDirInfoListener;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pDirInfo;

    .line 2058
    invoke-interface {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDirInfoListener;->onDirInfoReceived(Landroid/net/wifi/p2p/WifiP2pDirInfo;)V

    goto/16 :goto_1b5

    .line 2063
    :sswitch_4f
    if-eqz v0, :cond_1b5

    .line 2064
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDirInfoListener;

    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 2065
    invoke-interface {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$WifiP2pDirInfoListener;->onFailure(I)V

    goto/16 :goto_1b5

    .line 1995
    :sswitch_5b
    if-eqz v0, :cond_1b5

    .line 1996
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$ListenStateListener;

    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 1997
    invoke-interface {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$ListenStateListener;->onListenStateAvailable(I)V

    goto/16 :goto_1b5

    .line 2035
    :sswitch_67
    if-eqz v0, :cond_1b5

    .line 2036
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Bundle;

    .line 2037
    .local v1, "bundle":Landroid/os/Bundle;
    const-string v2, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PEER_ADDRESS"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/net/MacAddress;

    .line 2039
    .local v2, "deviceAddress":Landroid/net/MacAddress;
    nop

    .line 2040
    const-string v4, "android.net.wifi.p2p.EXTRA_PARAM_KEY_CREDENTIAL_TYPE"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2042
    .local v3, "credentialType":I
    const-string v4, "android.net.wifi.p2p.EXTRA_PARAM_KEY_PIN_OR_PASSWORD"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2044
    .local v4, "pinOrPassword":Ljava/lang/String;
    invoke-static {}, Lcom/android/wifi/x/com/android/wifi/flags/Flags;->externalApproverSupportForWfdr2PasswordBasedBootstrapping()Z

    move-result v5

    if-eqz v5, :cond_92

    const/4 v5, 0x2

    if-ne v3, v5, :cond_92

    .line 2046
    move-object v5, v0

    check-cast v5, Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;

    .line 2047
    invoke-interface {v5, v2, v4}, Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;->onPasswordGenerated(Landroid/net/MacAddress;Ljava/lang/String;)V

    goto :goto_98

    .line 2049
    :cond_92
    move-object v5, v0

    check-cast v5, Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;

    .line 2050
    invoke-interface {v5, v2, v4}, Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;->onPinGenerated(Landroid/net/MacAddress;Ljava/lang/String;)V

    .line 2052
    .end local v1    # "bundle":Landroid/os/Bundle;
    .end local v2    # "deviceAddress":Landroid/net/MacAddress;
    .end local v3    # "credentialType":I
    .end local v4    # "pinOrPassword":Ljava/lang/String;
    :goto_98
    goto/16 :goto_1b5

    .line 2025
    :sswitch_9a
    if-eqz v0, :cond_1b5

    .line 2026
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 2027
    .local v1, "requestType":I
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    .line 2028
    .local v2, "bundle":Landroid/os/Bundle;
    const-string v3, "android.net.wifi.p2p.EXTRA_PARAM_KEY_DEVICE"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 2029
    .local v3, "device":Landroid/net/wifi/p2p/WifiP2pDevice;
    const-string v4, "android.net.wifi.p2p.EXTRA_PARAM_KEY_CONFIG"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 2030
    .local v4, "config":Landroid/net/wifi/p2p/WifiP2pConfig;
    move-object v5, v0

    check-cast v5, Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;

    .line 2031
    invoke-interface {v5, v1, v4, v3}, Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;->onConnectionRequested(ILandroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 2032
    .end local v1    # "requestType":I
    .end local v2    # "bundle":Landroid/os/Bundle;
    .end local v3    # "device":Landroid/net/wifi/p2p/WifiP2pDevice;
    .end local v4    # "config":Landroid/net/wifi/p2p/WifiP2pConfig;
    goto/16 :goto_1b5

    .line 2019
    :sswitch_ba
    if-eqz v0, :cond_1b5

    .line 2020
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/net/MacAddress;

    iget v3, p1, Landroid/os/Message;->arg1:I

    .line 2021
    invoke-interface {v1, v2, v3}, Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;->onDetached(Landroid/net/MacAddress;I)V

    goto/16 :goto_1b5

    .line 2013
    :sswitch_ca
    if-eqz v0, :cond_1b5

    .line 2014
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/net/MacAddress;

    .line 2015
    invoke-interface {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$ExternalApproverRequestListener;->onAttached(Landroid/net/MacAddress;)V

    goto/16 :goto_1b5

    .line 2007
    :sswitch_d8
    if-eqz v0, :cond_1b5

    .line 2008
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$DeviceInfoListener;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 2009
    invoke-interface {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$DeviceInfoListener;->onDeviceInfoAvailable(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    goto/16 :goto_1b5

    .line 2001
    :sswitch_e6
    if-eqz v0, :cond_1b5

    .line 2002
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$NetworkInfoListener;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/net/NetworkInfo;

    .line 2003
    invoke-interface {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$NetworkInfoListener;->onNetworkInfoAvailable(Landroid/net/NetworkInfo;)V

    goto/16 :goto_1b5

    .line 1989
    :sswitch_f4
    if-eqz v0, :cond_1b5

    .line 1990
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;

    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 1991
    invoke-interface {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;->onDiscoveryStateAvailable(I)V

    goto/16 :goto_1b5

    .line 1983
    :sswitch_100
    if-eqz v0, :cond_1b5

    .line 1984
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$P2pStateListener;

    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 1985
    invoke-interface {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$P2pStateListener;->onP2pStateAvailable(I)V

    goto/16 :goto_1b5

    .line 1976
    :sswitch_10c
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 1977
    .local v1, "peerConfig":Landroid/net/wifi/p2p/WifiP2pConfig;
    if-eqz v0, :cond_1b5

    .line 1978
    move-object v2, v0

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pManager$OngoingPeerInfoListener;

    .line 1979
    invoke-interface {v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager$OngoingPeerInfoListener;->onOngoingPeerAvailable(Landroid/net/wifi/p2p/WifiP2pConfig;)V

    goto/16 :goto_1b5

    .line 1966
    .end local v1    # "peerConfig":Landroid/net/wifi/p2p/WifiP2pConfig;
    :sswitch_11a
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Bundle;

    .line 1967
    .local v1, "handoverBundle":Landroid/os/Bundle;
    if-eqz v0, :cond_1b5

    .line 1968
    if-eqz v1, :cond_129

    .line 1969
    const-string v2, "android.net.wifi.p2p.EXTRA_HANDOVER_MESSAGE"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_12a

    .line 1970
    :cond_129
    nop

    :goto_12a
    nop

    .line 1971
    .local v2, "handoverMessage":Ljava/lang/String;
    move-object v3, v0

    check-cast v3, Landroid/net/wifi/p2p/WifiP2pManager$HandoverMessageListener;

    .line 1972
    invoke-interface {v3, v2}, Landroid/net/wifi/p2p/WifiP2pManager$HandoverMessageListener;->onHandoverMessageAvailable(Ljava/lang/String;)V

    .line 1973
    .end local v2    # "handoverMessage":Ljava/lang/String;
    goto/16 :goto_1b5

    .line 1959
    .end local v1    # "handoverBundle":Landroid/os/Bundle;
    :sswitch_133
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pGroupList;

    .line 1960
    .local v1, "groups":Landroid/net/wifi/p2p/WifiP2pGroupList;
    if-eqz v0, :cond_1b5

    .line 1961
    move-object v2, v0

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pManager$PersistentGroupInfoListener;

    .line 1962
    invoke-interface {v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager$PersistentGroupInfoListener;->onPersistentGroupInfoAvailable(Landroid/net/wifi/p2p/WifiP2pGroupList;)V

    goto/16 :goto_1b5

    .line 1955
    .end local v1    # "groups":Landroid/net/wifi/p2p/WifiP2pGroupList;
    :sswitch_141
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;

    .line 1956
    .local v1, "resp":Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;
    iget-object v2, p0, Landroid/net/wifi/p2p/WifiP2pManager$Channel$P2pHandler;->this$0:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-static {v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$mhandleServiceResponse(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;)V

    .line 1957
    goto :goto_1b5

    .line 1949
    .end local v1    # "resp":Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;
    :sswitch_14b
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pGroup;

    .line 1950
    .local v1, "group":Landroid/net/wifi/p2p/WifiP2pGroup;
    if-eqz v0, :cond_1b5

    .line 1951
    move-object v2, v0

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;

    invoke-interface {v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;->onGroupInfoAvailable(Landroid/net/wifi/p2p/WifiP2pGroup;)V

    goto :goto_1b5

    .line 1943
    .end local v1    # "group":Landroid/net/wifi/p2p/WifiP2pGroup;
    :sswitch_158
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pInfo;

    .line 1944
    .local v1, "wifiP2pInfo":Landroid/net/wifi/p2p/WifiP2pInfo;
    if-eqz v0, :cond_1b5

    .line 1945
    move-object v2, v0

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;

    invoke-interface {v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;->onConnectionInfoAvailable(Landroid/net/wifi/p2p/WifiP2pInfo;)V

    goto :goto_1b5

    .line 1937
    .end local v1    # "wifiP2pInfo":Landroid/net/wifi/p2p/WifiP2pInfo;
    :sswitch_165
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pDeviceList;

    .line 1938
    .local v1, "peers":Landroid/net/wifi/p2p/WifiP2pDeviceList;
    if-eqz v0, :cond_1b5

    .line 1939
    move-object v2, v0

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;

    invoke-interface {v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;->onPeersAvailable(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V

    goto :goto_1b5

    .line 1932
    .end local v1    # "peers":Landroid/net/wifi/p2p/WifiP2pDeviceList;
    :sswitch_172
    if-eqz v0, :cond_1b5

    .line 1933
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    invoke-interface {v1}, Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;->onSuccess()V

    goto :goto_1b5

    .line 1900
    :sswitch_17b
    if-eqz v0, :cond_1b5

    .line 1901
    move-object v1, v0

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-interface {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;->onFailure(I)V

    goto :goto_1b5

    .line 1866
    :sswitch_186
    iget-object v1, p0, Landroid/net/wifi/p2p/WifiP2pManager$Channel$P2pHandler;->this$0:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-static {v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmChannelListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;

    move-result-object v1

    if-eqz v1, :cond_1b5

    .line 1867
    iget-object v1, p0, Landroid/net/wifi/p2p/WifiP2pManager$Channel$P2pHandler;->this$0:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-static {v1}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fgetmChannelListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;)Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;

    move-result-object v1

    invoke-interface {v1}, Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;->onChannelDisconnected()V

    .line 1868
    iget-object v1, p0, Landroid/net/wifi/p2p/WifiP2pManager$Channel$P2pHandler;->this$0:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-static {v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager$Channel;->-$$Nest$fputmChannelListener(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)V

    goto :goto_1b5

    .line 2080
    :cond_19d
    :goto_19d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignored "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiP2pManager"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2083
    :cond_1b5
    :goto_1b5
    return-void

    :pswitch_data_1b6
    .packed-switch 0x22067
        :pswitch_f
        :pswitch_8
        :pswitch_f
        :pswitch_f
    .end packed-switch

    :sswitch_data_1c2
    .sparse-switch
        0x11004 -> :sswitch_186
        0x22002 -> :sswitch_17b
        0x22003 -> :sswitch_172
        0x22005 -> :sswitch_17b
        0x22006 -> :sswitch_172
        0x22008 -> :sswitch_17b
        0x22009 -> :sswitch_172
        0x2200b -> :sswitch_17b
        0x2200c -> :sswitch_172
        0x2200e -> :sswitch_17b
        0x2200f -> :sswitch_172
        0x22011 -> :sswitch_17b
        0x22012 -> :sswitch_172
        0x22014 -> :sswitch_165
        0x22016 -> :sswitch_158
        0x22018 -> :sswitch_14b
        0x2201d -> :sswitch_17b
        0x2201e -> :sswitch_172
        0x22020 -> :sswitch_17b
        0x22021 -> :sswitch_172
        0x22023 -> :sswitch_17b
        0x22024 -> :sswitch_172
        0x22026 -> :sswitch_17b
        0x22027 -> :sswitch_172
        0x22029 -> :sswitch_17b
        0x2202a -> :sswitch_172
        0x2202c -> :sswitch_17b
        0x2202d -> :sswitch_172
        0x2202f -> :sswitch_17b
        0x22030 -> :sswitch_172
        0x22032 -> :sswitch_141
        0x22034 -> :sswitch_17b
        0x22035 -> :sswitch_172
        0x22037 -> :sswitch_17b
        0x22038 -> :sswitch_172
        0x2203a -> :sswitch_133
        0x2203c -> :sswitch_17b
        0x2203d -> :sswitch_172
        0x2203f -> :sswitch_17b
        0x22040 -> :sswitch_172
        0x22042 -> :sswitch_17b
        0x22043 -> :sswitch_172
        0x22045 -> :sswitch_17b
        0x22046 -> :sswitch_172
        0x22048 -> :sswitch_17b
        0x22049 -> :sswitch_172
        0x2204d -> :sswitch_11a
        0x22050 -> :sswitch_172
        0x22051 -> :sswitch_17b
        0x22053 -> :sswitch_17b
        0x22054 -> :sswitch_172
        0x22056 -> :sswitch_10c
        0x22058 -> :sswitch_17b
        0x22059 -> :sswitch_172
        0x2205b -> :sswitch_100
        0x2205d -> :sswitch_f4
        0x2205f -> :sswitch_e6
        0x22062 -> :sswitch_d8
        0x22064 -> :sswitch_17b
        0x22065 -> :sswitch_172
        0x22067 -> :sswitch_ca
        0x22068 -> :sswitch_ba
        0x22069 -> :sswitch_9a
        0x2206a -> :sswitch_67
        0x2206c -> :sswitch_17b
        0x2206d -> :sswitch_172
        0x2206f -> :sswitch_17b
        0x22070 -> :sswitch_172
        0x22072 -> :sswitch_17b
        0x22073 -> :sswitch_172
        0x22075 -> :sswitch_17b
        0x22076 -> :sswitch_5b
        0x22078 -> :sswitch_4f
        0x22079 -> :sswitch_3b
        0x2207b -> :sswitch_2f
        0x2207c -> :sswitch_1f
    .end sparse-switch
.end method
