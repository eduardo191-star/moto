.class public final synthetic Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

.field public final synthetic f$1:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    check-cast p1, Ljava/util/ArrayList;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->$r8$lambda$W5y4_vz1IVVSCjtkbNPlizsEyMI(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method
