.class public Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;
.super Ljava/lang/Object;
.source "Nl80211Native.java"


# instance fields
.field public final associationFrequencyMHz:I

.field public final currentRssiDbm:I

.field public final rxBitrateMbps:I

.field public final txBitrateMbps:I


# direct methods
.method private constructor <init>(IIII)V
    .registers 5

    .line 624
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 625
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->currentRssiDbm:I

    .line 626
    iput p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->txBitrateMbps:I

    .line 627
    iput p3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->rxBitrateMbps:I

    .line 628
    iput p4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->associationFrequencyMHz:I

    return-void
.end method

.method synthetic constructor <init>(IIIILcom/android/server/wifi/nl80211/Nl80211Native-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;-><init>(IIII)V

    return-void
.end method
