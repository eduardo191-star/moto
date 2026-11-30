.class public Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;
.super Ljava/lang/Object;
.source "Nl80211Utils.java"


# instance fields
.field private mSupportsExtSchedScanRelativeRssi:Z

.field private mSupportsHighAccuracyOneShotScan:Z

.field private mSupportsLowPowerOneShotScan:Z

.field private mSupportsLowSpanOneShotScan:Z

.field private mSupportsRandomMacOneShotScan:Z

.field private mSupportsRandomMacSchedScan:Z

.field private mSupportsTxMgmtFrameMcs:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmSupportsExtSchedScanRelativeRssi(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsExtSchedScanRelativeRssi:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsHighAccuracyOneShotScan(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsHighAccuracyOneShotScan:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsLowPowerOneShotScan(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsLowPowerOneShotScan:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsLowSpanOneShotScan(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsLowSpanOneShotScan:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsRandomMacOneShotScan(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsRandomMacOneShotScan:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsRandomMacSchedScan(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsRandomMacSchedScan:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsTxMgmtFrameMcs(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsTxMgmtFrameMcs:Z

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 176
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsRandomMacOneShotScan:Z

    .line 177
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsRandomMacSchedScan:Z

    .line 178
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsLowSpanOneShotScan:Z

    .line 179
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsLowPowerOneShotScan:Z

    .line 180
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsHighAccuracyOneShotScan:Z

    .line 181
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsTxMgmtFrameMcs:Z

    .line 182
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsExtSchedScanRelativeRssi:Z

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;
    .registers 3

    .line 244
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;Lcom/android/server/wifi/nl80211/Nl80211Utils-IA;)V

    return-object v0
.end method

.method public setSupportsExtSchedScanRelativeRssi(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;
    .registers 2

    .line 236
    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsExtSchedScanRelativeRssi:Z

    return-object p0
.end method

.method public setSupportsHighAccuracyOneShotScan(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;
    .registers 2

    .line 220
    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsHighAccuracyOneShotScan:Z

    return-object p0
.end method

.method public setSupportsLowPowerOneShotScan(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;
    .registers 2

    .line 212
    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsLowPowerOneShotScan:Z

    return-object p0
.end method

.method public setSupportsLowSpanOneShotScan(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;
    .registers 2

    .line 204
    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsLowSpanOneShotScan:Z

    return-object p0
.end method

.method public setSupportsRandomMacOneShotScan(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;
    .registers 2

    .line 188
    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsRandomMacOneShotScan:Z

    return-object p0
.end method

.method public setSupportsRandomMacSchedScan(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;
    .registers 2

    .line 196
    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsRandomMacSchedScan:Z

    return-object p0
.end method

.method public setSupportsTxMgmtFrameMcs(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;
    .registers 2

    .line 228
    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->mSupportsTxMgmtFrameMcs:Z

    return-object p0
.end method
