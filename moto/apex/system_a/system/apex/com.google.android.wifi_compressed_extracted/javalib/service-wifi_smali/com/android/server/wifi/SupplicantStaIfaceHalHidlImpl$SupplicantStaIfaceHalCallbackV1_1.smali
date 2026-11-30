.class public Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;
.super Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;
.source "SupplicantStaIfaceHalHidlImpl.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V
    .registers 5

    .line 2915
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v1

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiMonitor;)V

    return-void
.end method
