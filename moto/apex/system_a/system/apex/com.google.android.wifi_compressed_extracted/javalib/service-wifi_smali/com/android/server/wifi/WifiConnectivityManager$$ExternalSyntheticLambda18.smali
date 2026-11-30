.class public final synthetic Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiConnectivityManager;

.field public final synthetic f$1:Landroid/net/wifi/WifiConfiguration;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda18;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda18;->f$1:Landroid/net/wifi/WifiConfiguration;

    iput-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda18;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onAnswer(Lcom/android/server/wifi/ClientModeManager;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda18;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda18;->f$1:Landroid/net/wifi/WifiConfiguration;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda18;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->$r8$lambda$-WUu0-4N7DBdA9xR1zLkV-1-E_o(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method
