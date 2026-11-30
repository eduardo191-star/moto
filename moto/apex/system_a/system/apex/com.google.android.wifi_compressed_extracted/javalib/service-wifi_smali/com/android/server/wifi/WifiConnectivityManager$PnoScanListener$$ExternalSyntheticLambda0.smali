.class public final synthetic Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onHandled(ZZ)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    invoke-static {v0, p0, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->$r8$lambda$KDQbyx2obc_JPjVLVfX-MCy_K_o(Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;Ljava/util/List;ZZ)V

    return-void
.end method
