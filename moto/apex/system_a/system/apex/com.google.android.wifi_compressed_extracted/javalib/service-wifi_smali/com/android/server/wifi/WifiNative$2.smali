.class Lcom/android/server/wifi/WifiNative$2;
.super Ljava/lang/Object;
.source "WifiNative.java"

# interfaces
.implements Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNative;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 2

    .line 2357
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$2;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPnoRequestFailed()V
    .registers 9

    const/4 v6, 0x0

    const/4 v7, 0x3

    const/16 v0, 0x2d0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 2365
    invoke-static/range {v0 .. v7}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIZZZZI)V

    return-void
.end method

.method public onPnoRequestSucceeded()V
    .registers 1

    .line 2360
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$2;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementPnoScanStartAttemptCount()V

    return-void
.end method
