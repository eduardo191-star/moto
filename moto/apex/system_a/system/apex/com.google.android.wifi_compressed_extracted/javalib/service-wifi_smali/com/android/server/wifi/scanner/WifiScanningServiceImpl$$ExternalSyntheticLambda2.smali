.class public final synthetic Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/net/wifi/IWifiScannerListener;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/IWifiScannerListener;I)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;->f$3:Landroid/net/wifi/IWifiScannerListener;

    iput p5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;->f$3:Landroid/net/wifi/IWifiScannerListener;

    iget p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;->f$4:I

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->$r8$lambda$D7Tbc9HtyFeQOA_o_OGB4hs_DeE(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/IWifiScannerListener;I)V

    return-void
.end method
