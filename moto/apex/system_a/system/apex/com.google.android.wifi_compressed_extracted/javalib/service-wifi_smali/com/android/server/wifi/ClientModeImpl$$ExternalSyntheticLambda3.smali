.class public final synthetic Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ClientModeImpl;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/net/wifi/hotspot2/OsuProvider;

.field public final synthetic f$3:Landroid/net/wifi/hotspot2/IProvisioningCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ClientModeImpl;ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/ClientModeImpl;

    iput p2, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;->f$2:Landroid/net/wifi/hotspot2/OsuProvider;

    iput-object p4, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;->f$3:Landroid/net/wifi/hotspot2/IProvisioningCallback;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;->f$1:I

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;->f$2:Landroid/net/wifi/hotspot2/OsuProvider;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda3;->f$3:Landroid/net/wifi/hotspot2/IProvisioningCallback;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/ClientModeImpl;->$r8$lambda$vhegopU-OsySvQAqzDhl1ggACiM(Lcom/android/server/wifi/ClientModeImpl;ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
