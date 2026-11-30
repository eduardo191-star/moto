.class public final synthetic Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface$getConnectionCapabilitiesCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

.field public final synthetic f$1:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda13;->f$1:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda13;->f$1:Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    invoke-static {v0, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->$r8$lambda$8z9l-iPQ0iTlCmk7Ephyj51H7oc(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;)V

    return-void
.end method
