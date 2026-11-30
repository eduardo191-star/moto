.class Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;
.super Ljava/lang/Object;
.source "WifiSignalPollResults.java"


# instance fields
.field public final currentRssiDbm:I

.field public final frequencyMHz:I

.field public final linkId:I

.field public final rxBitrateMbps:I

.field public final txBitrateMbps:I


# direct methods
.method constructor <init>(IIIII)V
    .registers 6

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->linkId:I

    .line 44
    iput p2, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->currentRssiDbm:I

    .line 45
    iput p3, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->txBitrateMbps:I

    .line 46
    iput p4, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->rxBitrateMbps:I

    .line 47
    iput p5, p0, Lcom/android/server/wifi/WifiSignalPollResults$SignalPollResult;->frequencyMHz:I

    return-void
.end method
