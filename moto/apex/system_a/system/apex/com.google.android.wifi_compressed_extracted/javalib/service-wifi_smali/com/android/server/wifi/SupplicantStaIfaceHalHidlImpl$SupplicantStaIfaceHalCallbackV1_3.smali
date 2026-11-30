.class public Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;
.super Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;
.source "SupplicantStaIfaceHalHidlImpl.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V
    .registers 4

    .line 2929
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/WifiMonitor;)V

    return-void
.end method
