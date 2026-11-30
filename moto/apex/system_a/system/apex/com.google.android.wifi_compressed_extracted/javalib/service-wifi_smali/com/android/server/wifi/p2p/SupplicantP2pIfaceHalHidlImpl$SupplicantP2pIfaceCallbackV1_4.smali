.class public Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantP2pIfaceCallbackV1_4;
.super Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;
.source "SupplicantP2pIfaceHalHidlImpl.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;Ljava/lang/String;)V
    .registers 4

    .line 348
    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->-$$Nest$fgetmMonitor(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;)Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlV1_4Impl;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pMonitor;)V

    return-void
.end method
