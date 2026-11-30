.class public final synthetic Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIface$createNfcHandoverRequestMessageCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->$r8$lambda$u_Xkckg99_H7a46FMaS0-eKGr3w(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResult;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V

    return-void
.end method
