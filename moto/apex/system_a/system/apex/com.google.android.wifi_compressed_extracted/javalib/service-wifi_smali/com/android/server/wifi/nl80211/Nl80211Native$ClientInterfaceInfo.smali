.class Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;
.super Ljava/lang/Object;
.source "Nl80211Native.java"


# instance fields
.field public associated:Z

.field public associatedBssid:[B

.field public associatedFreqMhz:I

.field public enodevCounter:I

.field public final ifIndex:I

.field public final ifName:Ljava/lang/String;

.field public final pnoScanEventCallback:Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;

.field public pnoScanStarted:Z

.field public final scanCallbackExecutor:Ljava/util/concurrent/Executor;

.field public final scanEventCallback:Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;

.field public scanning:Z

.field public wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;


# direct methods
.method constructor <init>(Ljava/lang/String;ILcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;)V
    .registers 7

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    iput-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->ifName:Ljava/lang/String;

    .line 133
    iput p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->ifIndex:I

    .line 134
    iput-object p3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    .line 135
    iput-object p4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->scanCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 136
    iput-object p5, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->scanEventCallback:Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;

    .line 137
    iput-object p6, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->pnoScanEventCallback:Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;

    return-void
.end method
