.class public Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_4;
.super Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;
.source "SupplicantStaIfaceHalHidlImpl.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V
    .registers 9

    .line 2936
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v4

    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmSsidTranslator(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/server/wifi/SsidTranslator;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/SsidTranslator;)V

    return-void
.end method
