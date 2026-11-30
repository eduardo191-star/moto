.class public final synthetic Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiConnectivityManager;

.field public final synthetic f$1:Lcom/android/server/wifi/ClientModeManager;

.field public final synthetic f$2:Landroid/net/wifi/WifiConfiguration;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda10;->f$1:Lcom/android/server/wifi/ClientModeManager;

    iput-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda10;->f$2:Landroid/net/wifi/WifiConfiguration;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda10;->f$1:Lcom/android/server/wifi/ClientModeManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda10;->f$2:Landroid/net/wifi/WifiConfiguration;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiConnectivityManager;->$r8$lambda$coef9hSeZHRACNkvh-KZWXioXV4(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/ClientModeManager;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method
