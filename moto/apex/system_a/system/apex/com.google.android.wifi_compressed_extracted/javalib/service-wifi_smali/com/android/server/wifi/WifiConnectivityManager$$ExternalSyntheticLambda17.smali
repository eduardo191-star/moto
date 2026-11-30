.class public final synthetic Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiConnectivityManager;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Landroid/net/wifi/WifiConfiguration;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;ZLandroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$2:Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;

    iput-boolean p4, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$3:Z

    iput-object p5, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$4:Landroid/net/wifi/WifiConfiguration;

    iput-object p6, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onAnswer(Lcom/android/server/wifi/ClientModeManager;)V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$2:Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;

    iget-boolean v3, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$3:Z

    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$4:Landroid/net/wifi/WifiConfiguration;

    iget-object v5, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda17;->f$5:Ljava/lang/String;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lcom/android/server/wifi/WifiConnectivityManager;->$r8$lambda$xljI80yZLYdLGk753s7ALbmvwmk(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;ZLandroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method
