.class public final synthetic Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/IWifiScannerListener;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/net/wifi/IWifiScannerListener;

    iput p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/net/wifi/IWifiScannerListener;

    iget v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->$r8$lambda$UAAt0ib5BF9o2Dr0342x3DvREmk(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    return-void
.end method
