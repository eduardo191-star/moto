.class public Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;
.super Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;
.source "SupplicantStaIfaceHalHidlImpl.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V
    .registers 5

    .line 2922
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Landroid/content/Context;

    move-result-object v0

    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->-$$Nest$fgetmSsidTranslator(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/server/wifi/SsidTranslator;

    move-result-object v1

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    return-void
.end method
