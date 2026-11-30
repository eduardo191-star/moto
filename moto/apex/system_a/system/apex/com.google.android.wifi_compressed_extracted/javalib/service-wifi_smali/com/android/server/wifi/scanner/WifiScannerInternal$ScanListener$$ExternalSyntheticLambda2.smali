.class public final synthetic Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

.field public final synthetic f$1:[Landroid/net/wifi/WifiScanner$ScanData;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;[Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda2;->f$1:[Landroid/net/wifi/WifiScanner$ScanData;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda2;->f$1:[Landroid/net/wifi/WifiScanner$ScanData;

    invoke-static {v0, p0}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->$r8$lambda$UzrDPWgDTHk_1ZjFx57YFnKakfA(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;[Landroid/net/wifi/WifiScanner$ScanData;)V

    return-void
.end method
