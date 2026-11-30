.class public final synthetic Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/wifi/WifiScanner$ScanListener;


# direct methods
.method public synthetic constructor <init>(Landroid/net/wifi/WifiScanner$ScanListener;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda4;->f$0:Landroid/net/wifi/WifiScanner$ScanListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda4;->f$0:Landroid/net/wifi/WifiScanner$ScanListener;

    invoke-interface {p0}, Landroid/net/wifi/WifiScanner$ActionListener;->onSuccess()V

    return-void
.end method
