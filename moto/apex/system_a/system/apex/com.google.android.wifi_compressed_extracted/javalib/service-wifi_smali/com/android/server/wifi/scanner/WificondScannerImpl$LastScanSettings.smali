.class Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;
.super Ljava/lang/Object;
.source "WificondScannerImpl.java"


# instance fields
.field public reportSingleScanFullResults:Z

.field public singleScanEventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

.field public singleScanFreqs:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

.field public startTimeNanos:J


# direct methods
.method constructor <init>(JZLcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)V
    .registers 6

    .line 545
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 546
    iput-wide p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->startTimeNanos:J

    .line 547
    iput-boolean p3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->reportSingleScanFullResults:Z

    .line 548
    iput-object p4, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->singleScanFreqs:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    .line 549
    iput-object p5, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->singleScanEventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

    return-void
.end method
