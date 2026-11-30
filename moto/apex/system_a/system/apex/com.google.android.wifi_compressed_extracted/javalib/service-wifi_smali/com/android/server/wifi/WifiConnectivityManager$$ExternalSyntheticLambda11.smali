.class public final synthetic Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiConnectivityManager;

.field public final synthetic f$1:Ljava/lang/Runnable;

.field public final synthetic f$2:Lcom/android/server/wifi/ClientModeManager;

.field public final synthetic f$3:Landroid/net/wifi/WifiConfiguration;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/Runnable;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;->f$1:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;->f$2:Lcom/android/server/wifi/ClientModeManager;

    iput-object p4, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;->f$3:Landroid/net/wifi/WifiConfiguration;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;->f$1:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;->f$2:Lcom/android/server/wifi/ClientModeManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda11;->f$3:Landroid/net/wifi/WifiConfiguration;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/WifiConnectivityManager;->$r8$lambda$JpEHrUxU4DwdTvBuwI3DXYkY1lA(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/Runnable;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method
