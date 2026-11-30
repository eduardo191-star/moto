.class public final synthetic Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface$getKeyMgmtCapabilitiesCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

.field public final synthetic f$1:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

.field public final synthetic f$2:Lcom/android/server/wifi/util/GeneralUtil$Mutable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda9;->f$1:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda9;->f$2:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda9;->f$1:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda9;->f$2:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-static {v0, v1, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->$r8$lambda$fhd8P7UBloKd2k1e1wxbuiQoxFY(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method
