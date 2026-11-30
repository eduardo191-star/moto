.class public final synthetic Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/wifi/WifiScanner$PnoScanListener;

.field public final synthetic f$1:[Landroid/net/wifi/ScanResult;


# direct methods
.method public synthetic constructor <init>(Landroid/net/wifi/WifiScanner$PnoScanListener;[Landroid/net/wifi/ScanResult;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda0;->f$0:Landroid/net/wifi/WifiScanner$PnoScanListener;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda0;->f$1:[Landroid/net/wifi/ScanResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda0;->f$0:Landroid/net/wifi/WifiScanner$PnoScanListener;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda0;->f$1:[Landroid/net/wifi/ScanResult;

    invoke-static {v0, p0}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->$r8$lambda$cW0zlufNwB-TvbKAAG-9MR11jhI(Landroid/net/wifi/WifiScanner$PnoScanListener;[Landroid/net/wifi/ScanResult;)V

    return-void
.end method
