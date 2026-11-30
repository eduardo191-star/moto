.class public final synthetic Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapAnonymousIdentityCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

.field public final synthetic f$1:Lcom/android/server/wifi/util/GeneralUtil$Mutable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda9;->f$1:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda9;->f$1:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-static {v0, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->$r8$lambda$_T8fpvy2LTVGgq9fDLrBUOO5Bx0(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V

    return-void
.end method
