.class public Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallbackV1_4;
.super Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;
.source "SupplicantStaNetworkHalHidlImpl.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;ILjava/lang/String;)V
    .registers 11

    .line 3941
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->-$$Nest$fgetmIfaceName(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v6

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/SupplicantStaNetworkCallbackHidlV1_4Impl;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiMonitor;)V

    return-void
.end method
