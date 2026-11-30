.class public Lcom/android/server/wifi/util/LastCallerInfoManager;
.super Ljava/lang/Object;
.source "LastCallerInfoManager.java"


# instance fields
.field private final mLastCallerInfoMap:Landroid/util/SparseArray;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/LastCallerInfoManager;->mLastCallerInfoMap:Landroid/util/SparseArray;

    return-void
.end method

.method private convertApiName(I)Ljava/lang/String;
    .registers 2

    packed-switch p1, :pswitch_data_72

    .line 131
    const-string p0, "Unknown"

    return-object p0

    .line 129
    :pswitch_6
    const-string p0, "API_SET_PNO_SCAN_ENABLED"

    return-object p0

    .line 127
    :pswitch_9
    const-string p0, "API_SET_TDLS_ENABLED_WITH_MAC_ADDRESS"

    return-object p0

    .line 125
    :pswitch_c
    const-string p0, "API_SET_TDLS_ENABLED"

    return-object p0

    .line 123
    :pswitch_f
    const-string p0, "API_WIFI_SCANNER_START_SCAN"

    return-object p0

    .line 121
    :pswitch_12
    const-string p0, "API_P2P_SET_CHANNELS"

    return-object p0

    .line 119
    :pswitch_15
    const-string p0, "API_P2P_STOP_LISTENING"

    return-object p0

    .line 117
    :pswitch_18
    const-string p0, "API_P2P_START_LISTENING"

    return-object p0

    .line 115
    :pswitch_1b
    const-string p0, "API_P2P_REMOVE_GROUP"

    return-object p0

    .line 113
    :pswitch_1e
    const-string p0, "API_P2P_CREATE_GROUP_P2P_CONFIG"

    return-object p0

    .line 111
    :pswitch_21
    const-string p0, "API_P2P_CREATE_GROUP"

    return-object p0

    .line 109
    :pswitch_24
    const-string p0, "API_P2P_CANCEL_CONNECT"

    return-object p0

    .line 107
    :pswitch_27
    const-string p0, "API_P2P_CONNECT"

    return-object p0

    .line 105
    :pswitch_2a
    const-string p0, "API_P2P_STOP_PEER_DISCOVERY"

    return-object p0

    .line 103
    :pswitch_2d
    const-string p0, "API_P2P_DISCOVER_PEERS_ON_SPECIFIC_FREQUENCY"

    return-object p0

    .line 101
    :pswitch_30
    const-string p0, "API_P2P_DISCOVER_PEERS_ON_SOCIAL_CHANNELS"

    return-object p0

    .line 99
    :pswitch_33
    const-string p0, "API_P2P_DISCOVER_PEERS"

    return-object p0

    .line 97
    :pswitch_36
    const-string p0, "API_START_LOCAL_ONLY_HOTSPOT"

    return-object p0

    .line 95
    :pswitch_39
    const-string p0, "API_START_SCAN"

    return-object p0

    .line 93
    :pswitch_3c
    const-string p0, "API_SAVE"

    return-object p0

    .line 91
    :pswitch_3f
    const-string p0, "API_FORGET"

    return-object p0

    .line 89
    :pswitch_42
    const-string p0, "API_ENABLE_NETWORK"

    return-object p0

    .line 87
    :pswitch_45
    const-string p0, "API_DISABLE_NETWORK"

    return-object p0

    .line 85
    :pswitch_48
    const-string p0, "API_CONNECT_NETWORK_ID"

    return-object p0

    .line 83
    :pswitch_4b
    const-string p0, "API_CONNECT_CONFIG"

    return-object p0

    .line 81
    :pswitch_4e
    const-string p0, "API_ALLOW_AUTOJOIN"

    return-object p0

    .line 79
    :pswitch_51
    const-string p0, "API_UPDATE_NETWORK"

    return-object p0

    .line 77
    :pswitch_54
    const-string p0, "API_ADD_NETWORK"

    return-object p0

    .line 75
    :pswitch_57
    const-string p0, "API_SET_THIRD_PARTY_APPS_ENABLING_WIFI_CONFIRMATION_DIALOG"

    return-object p0

    .line 73
    :pswitch_5a
    const-string p0, "API_SET_NETWORK_SELECTION_CONFIG"

    return-object p0

    .line 71
    :pswitch_5d
    const-string p0, "API_SET_ONE_SHOT_SCREEN_ON_CONNECTIVITY_SCAN_DELAY"

    return-object p0

    .line 69
    :pswitch_60
    const-string p0, "SetScanScanSchedule"

    return-object p0

    .line 67
    :pswitch_63
    const-string p0, "AutojoinGlobal"

    return-object p0

    .line 65
    :pswitch_66
    const-string p0, "TetheredHotspot"

    return-object p0

    .line 63
    :pswitch_69
    const-string p0, "SoftAp"

    return-object p0

    .line 61
    :pswitch_6c
    const-string p0, "WifiEnabled"

    return-object p0

    .line 59
    :pswitch_6f
    const-string p0, "ScanningEnabled"

    return-object p0

    :pswitch_data_72
    .packed-switch 0x1
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 7

    .line 139
    const-string v0, "Dump of LastCallerInfoManager"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 140
    :goto_6
    iget-object v1, p0, Lcom/android/server/wifi/util/LastCallerInfoManager;->mLastCallerInfoMap:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_4d

    .line 141
    iget-object v1, p0, Lcom/android/server/wifi/util/LastCallerInfoManager;->mLastCallerInfoMap:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/util/LastCallerInfoManager;->convertApiName(I)Ljava/lang/String;

    move-result-object v1

    .line 142
    iget-object v2, p0, Lcom/android/server/wifi/util/LastCallerInfoManager;->mLastCallerInfoMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;

    invoke-virtual {v2}, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->toString()Ljava/lang/String;

    move-result-object v2

    .line 143
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "API key="

    .line 144
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wifi/util/LastCallerInfoManager;->mLastCallerInfoMap:Landroid/util/SparseArray;

    .line 145
    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " API name="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    .line 147
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_4d
    return-void
.end method

.method public get(I)Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;
    .registers 3

    .line 48
    iget-object v0, p0, Lcom/android/server/wifi/util/LastCallerInfoManager;->mLastCallerInfoMap:Landroid/util/SparseArray;

    monitor-enter v0

    .line 49
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/util/LastCallerInfoManager;->mLastCallerInfoMap:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    .line 50
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public put(IIIILjava/lang/String;Z)V
    .registers 15

    .line 36
    iget-object v1, p0, Lcom/android/server/wifi/util/LastCallerInfoManager;->mLastCallerInfoMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 37
    :try_start_3
    new-instance v2, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v2 .. v7}, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;-><init>(IIILjava/lang/String;Z)V

    .line 38
    iget-object p0, p0, Lcom/android/server/wifi/util/LastCallerInfoManager;->mLastCallerInfoMap:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 39
    monitor-exit v1

    return-void

    :catchall_14
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_14

    throw p0
.end method
