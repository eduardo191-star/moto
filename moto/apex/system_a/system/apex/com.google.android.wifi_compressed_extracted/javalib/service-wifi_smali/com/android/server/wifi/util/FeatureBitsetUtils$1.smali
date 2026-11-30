.class Lcom/android/server/wifi/util/FeatureBitsetUtils$1;
.super Landroid/util/SparseArray;
.source "FeatureBitsetUtils.java"


# direct methods
.method constructor <init>()V
    .registers 3

    .line 30
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 v0, 0x0

    .line 32
    const-string v1, "WIFI_FEATURE_INFRA"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x2

    .line 33
    const-string v1, "WIFI_FEATURE_PASSPOINT"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x3

    .line 34
    const-string v1, "WIFI_FEATURE_P2P"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x4

    .line 35
    const-string v1, "WIFI_FEATURE_MOBILE_HOTSPOT"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x5

    .line 36
    const-string v1, "WIFI_FEATURE_SCANNER"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x6

    .line 37
    const-string v1, "WIFI_FEATURE_AWARE"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 v0, 0x7

    .line 38
    const-string v1, "WIFI_FEATURE_D2D_RTT"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x8

    .line 39
    const-string v1, "WIFI_FEATURE_D2AP_RTT"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0xa

    .line 40
    const-string v1, "WIFI_FEATURE_PNO"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0xc

    .line 41
    const-string v1, "WIFI_FEATURE_TDLS"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0xd

    .line 42
    const-string v1, "WIFI_FEATURE_TDLS_OFFCHANNEL"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0xf

    .line 43
    const-string v1, "WIFI_FEATURE_AP_STA"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x10

    .line 44
    const-string v1, "WIFI_FEATURE_LINK_LAYER_STATS"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x11

    .line 45
    const-string v1, "WIFI_FEATURE_LOGGER"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x13

    .line 46
    const-string v1, "WIFI_FEATURE_RSSI_MONITOR"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x14

    .line 47
    const-string v1, "WIFI_FEATURE_MKEEP_ALIVE"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x15

    .line 48
    const-string v1, "WIFI_FEATURE_CONFIG_NDO"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x17

    .line 49
    const-string v1, "WIFI_FEATURE_CONTROL_ROAMING"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x18

    .line 50
    const-string v1, "WIFI_FEATURE_IE_WHITELIST"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x19

    .line 51
    const-string v1, "WIFI_FEATURE_SCAN_RAND"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x1a

    .line 52
    const-string v1, "WIFI_FEATURE_TX_POWER_LIMIT"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x1b

    .line 53
    const-string v1, "WIFI_FEATURE_WPA3_SAE"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x1c

    .line 54
    const-string v1, "WIFI_FEATURE_WPA3_SUITE_B"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x1d

    .line 55
    const-string v1, "WIFI_FEATURE_OWE"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x1e

    .line 56
    const-string v1, "WIFI_FEATURE_LOW_LATENCY"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x1f

    .line 57
    const-string v1, "WIFI_FEATURE_DPP"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x20

    .line 58
    const-string v1, "WIFI_FEATURE_P2P_RAND_MAC"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x21

    .line 59
    const-string v1, "WIFI_FEATURE_CONNECTED_RAND_MAC"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x22

    .line 60
    const-string v1, "WIFI_FEATURE_AP_RAND_MAC"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x23

    .line 61
    const-string v1, "WIFI_FEATURE_MBO"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x24

    .line 62
    const-string v1, "WIFI_FEATURE_OCE"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x25

    .line 63
    const-string v1, "WIFI_FEATURE_WAPI"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x26

    .line 64
    const-string v1, "WIFI_FEATURE_FILS_SHA256"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x27

    .line 65
    const-string v1, "WIFI_FEATURE_FILS_SHA384"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x28

    .line 66
    const-string v1, "WIFI_FEATURE_SAE_PK"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x29

    .line 67
    const-string v1, "WIFI_FEATURE_STA_BRIDGED_AP"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x2a

    .line 68
    const-string v1, "WIFI_FEATURE_BRIDGED_AP"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x2b

    .line 69
    const-string v1, "WIFI_FEATURE_INFRA_60G"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x2c

    .line 70
    const-string v1, "WIFI_FEATURE_ADDITIONAL_STA_LOCAL_ONLY"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x2d

    .line 72
    const-string v1, "WIFI_FEATURE_ADDITIONAL_STA_MBB"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x2e

    .line 73
    const-string v1, "WIFI_FEATURE_ADDITIONAL_STA_RESTRICTED"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x2f

    .line 75
    const-string v1, "WIFI_FEATURE_DPP_ENROLLEE_RESPONDER"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x30

    .line 77
    const-string v1, "WIFI_FEATURE_PASSPOINT_TERMS_AND_CONDITIONS"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x31

    .line 79
    const-string v1, "WIFI_FEATURE_SAE_H2E"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x32

    .line 80
    const-string v1, "WIFI_FEATURE_WFD_R2"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x33

    .line 81
    const-string v1, "WIFI_FEATURE_DECORATED_IDENTITY"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x34

    .line 82
    const-string v1, "WIFI_FEATURE_TRUST_ON_FIRST_USE"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x35

    .line 83
    const-string v1, "WIFI_FEATURE_ADDITIONAL_STA_MULTI_INTERNET"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x36

    .line 85
    const-string v1, "WIFI_FEATURE_DPP_AKM"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x37

    .line 86
    const-string v1, "WIFI_FEATURE_SET_TLS_MINIMUM_VERSION"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x38

    .line 88
    const-string v1, "WIFI_FEATURE_TLS_V1_3"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x39

    .line 89
    const-string v1, "WIFI_FEATURE_DUAL_BAND_SIMULTANEOUS"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x3a

    .line 91
    const-string v1, "WIFI_FEATURE_T2LM_NEGOTIATION"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x3b

    .line 92
    const-string v1, "WIFI_FEATURE_WEP"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x3c

    .line 93
    const-string v1, "WIFI_FEATURE_WPA_PERSONAL"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x3d

    .line 94
    const-string v1, "WIFI_FEATURE_AGGRESSIVE_ROAMING_MODE_SUPPORT"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x3e

    .line 96
    const-string v1, "WIFI_FEATURE_D2D_WHEN_INFRA_STA_DISABLED"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x3f

    .line 98
    const-string v1, "WIFI_FEATURE_SOFTAP_MLO"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/16 v0, 0x40

    .line 99
    const-string v1, "WIFI_FEATURE_MULTIPLE_MLD_ON_SAP"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    return-void
.end method
