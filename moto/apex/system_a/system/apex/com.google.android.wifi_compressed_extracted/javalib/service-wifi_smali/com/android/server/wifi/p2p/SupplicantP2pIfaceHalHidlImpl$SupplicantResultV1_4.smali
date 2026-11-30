.class Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultV1_4;
.super Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;
.source "SupplicantP2pIfaceHalHidlImpl.java"


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 2855
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected getCode(Ljava/lang/Object;)I
    .registers 2

    .line 2859
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    .line 2861
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;->code:I

    return p0
.end method

.method protected getDebugMessage(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 2865
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    .line 2867
    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;->debugMessage:Ljava/lang/String;

    return-object p0
.end method
