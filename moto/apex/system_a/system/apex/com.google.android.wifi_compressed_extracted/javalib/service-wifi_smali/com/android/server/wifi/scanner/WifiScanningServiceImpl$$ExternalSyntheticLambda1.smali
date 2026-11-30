.class public final synthetic Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/IScanDataListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IScanDataListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda1;->f$1:Landroid/net/wifi/IScanDataListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda1;->f$1:Landroid/net/wifi/IScanDataListener;

    invoke-static {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->$r8$lambda$9e0zKKp4-Ey1aheug-0LlyOLkM4(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IScanDataListener;)V

    return-void
.end method
