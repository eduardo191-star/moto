.class public final synthetic Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$listInterfacesCallback;


# instance fields
.field public final synthetic f$0:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda16;->f$0:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$$ExternalSyntheticLambda16;->f$0:Ljava/util/ArrayList;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->$r8$lambda$CX_HsMr9gHSrqDz27qMVM5GLvEs(Ljava/util/ArrayList;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V

    return-void
.end method
