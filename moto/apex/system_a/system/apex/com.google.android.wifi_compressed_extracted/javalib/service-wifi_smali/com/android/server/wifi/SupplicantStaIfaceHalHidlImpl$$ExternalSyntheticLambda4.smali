.class public final synthetic Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda4;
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

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda4;->f$0:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final onValues(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda4;->f$0:Ljava/util/ArrayList;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->$r8$lambda$SQe_rrq66VXtBcGDPFTPi_DrFRs(Ljava/util/ArrayList;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V

    return-void
.end method
