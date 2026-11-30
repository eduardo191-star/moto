.class public Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;
.super Ljava/lang/Object;
.source "Nl80211Utils.java"


# instance fields
.field public final supportsExtSchedScanRelativeRssi:Z

.field public final supportsHighAccuracyOneShotScan:Z

.field public final supportsLowPowerOneShotScan:Z

.field public final supportsLowSpanOneShotScan:Z

.field public final supportsRandomMacOneShotScan:Z

.field public final supportsRandomMacSchedScan:Z

.field public final supportsTxMgmtFrameMcs:Z


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)V
    .registers 3

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->-$$Nest$fgetmSupportsRandomMacOneShotScan(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsRandomMacOneShotScan:Z

    .line 167
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->-$$Nest$fgetmSupportsRandomMacSchedScan(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsRandomMacSchedScan:Z

    .line 168
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->-$$Nest$fgetmSupportsLowSpanOneShotScan(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsLowSpanOneShotScan:Z

    .line 169
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->-$$Nest$fgetmSupportsLowPowerOneShotScan(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsLowPowerOneShotScan:Z

    .line 170
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->-$$Nest$fgetmSupportsHighAccuracyOneShotScan(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsHighAccuracyOneShotScan:Z

    .line 171
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->-$$Nest$fgetmSupportsTxMgmtFrameMcs(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsTxMgmtFrameMcs:Z

    .line 172
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->-$$Nest$fgetmSupportsExtSchedScanRelativeRssi(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsExtSchedScanRelativeRssi:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;Lcom/android/server/wifi/nl80211/Nl80211Utils-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)V

    return-void
.end method
