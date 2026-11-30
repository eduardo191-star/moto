.class public final synthetic Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/IWifiScannerListener;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;->f$1:Landroid/net/wifi/IWifiScannerListener;

    iput-object p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;->f$1:Landroid/net/wifi/IWifiScannerListener;

    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;->f$2:Ljava/lang/String;

    iget p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;->f$3:I

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->$r8$lambda$l75KO-iduzmBEglcEXnodYG_wqQ(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;I)V

    return-void
.end method
