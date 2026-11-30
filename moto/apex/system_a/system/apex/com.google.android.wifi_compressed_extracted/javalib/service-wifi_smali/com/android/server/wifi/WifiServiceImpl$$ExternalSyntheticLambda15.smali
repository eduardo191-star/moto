.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/os/IBinder;

.field public final synthetic f$2:Landroid/net/wifi/IWifiConnectedNetworkScorer;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda15;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda15;->f$1:Landroid/os/IBinder;

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda15;->f$2:Landroid/net/wifi/IWifiConnectedNetworkScorer;

    iput p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda15;->f$3:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda15;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda15;->f$1:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda15;->f$2:Landroid/net/wifi/IWifiConnectedNetworkScorer;

    iget p0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda15;->f$3:I

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$--3O1VHP7XYZ3gLWNWRFVvvTeok(Lcom/android/server/wifi/WifiServiceImpl;Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
