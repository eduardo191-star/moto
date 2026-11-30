.class public final synthetic Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiConnectivityManager;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Ljava/util/List;

.field public final synthetic f$5:Ljava/util/List;

.field public final synthetic f$6:Landroid/net/wifi/WifiConfiguration;

.field public final synthetic f$7:Landroid/net/wifi/WifiConfiguration;

.field public final synthetic f$8:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 10

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$2:Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;

    iput-object p4, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$3:Ljava/util/List;

    iput-object p5, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$4:Ljava/util/List;

    iput-object p6, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$5:Ljava/util/List;

    iput-object p7, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$6:Landroid/net/wifi/WifiConfiguration;

    iput-object p8, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$7:Landroid/net/wifi/WifiConfiguration;

    iput-object p9, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$8:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onAnswer(Lcom/android/server/wifi/ClientModeManager;)V
    .registers 12

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$2:Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;

    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$3:Ljava/util/List;

    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$4:Ljava/util/List;

    iget-object v5, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$5:Ljava/util/List;

    iget-object v6, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$6:Landroid/net/wifi/WifiConfiguration;

    iget-object v7, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$7:Landroid/net/wifi/WifiConfiguration;

    iget-object v8, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda8;->f$8:Ljava/lang/String;

    move-object v9, p1

    invoke-static/range {v0 .. v9}, Lcom/android/server/wifi/WifiConnectivityManager;->$r8$lambda$HbzT0FQ-KYJ6b6GJNKwHGIKfAVI(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;Lcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method
