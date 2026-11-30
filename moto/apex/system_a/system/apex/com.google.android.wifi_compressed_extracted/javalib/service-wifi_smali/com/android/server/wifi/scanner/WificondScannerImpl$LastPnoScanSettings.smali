.class Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;
.super Ljava/lang/Object;
.source "WificondScannerImpl.java"


# instance fields
.field public pnoNetworkList:[Lcom/android/server/wifi/WifiNative$PnoNetwork;

.field public pnoScanEventHandler:Lcom/android/server/wifi/WifiNative$PnoEventHandler;

.field public startTimeNanos:J


# direct methods
.method constructor <init>(J[Lcom/android/server/wifi/WifiNative$PnoNetwork;Lcom/android/server/wifi/WifiNative$PnoEventHandler;)V
    .registers 5

    .line 562
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 563
    iput-wide p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;->startTimeNanos:J

    .line 564
    iput-object p3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;->pnoNetworkList:[Lcom/android/server/wifi/WifiNative$PnoNetwork;

    .line 565
    iput-object p4, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;->pnoScanEventHandler:Lcom/android/server/wifi/WifiNative$PnoEventHandler;

    return-void
.end method
