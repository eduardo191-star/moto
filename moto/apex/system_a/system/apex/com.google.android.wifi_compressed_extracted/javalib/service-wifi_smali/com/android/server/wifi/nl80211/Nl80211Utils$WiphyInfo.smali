.class public Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;
.super Ljava/lang/Object;
.source "Nl80211Utils.java"


# instance fields
.field public final bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

.field public final driverCapabilities:Lcom/android/server/wifi/nl80211/Nl80211Utils$DriverCapabilities;

.field public final scanCapabilities:Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;

.field public final wiphyFeatures:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;Lcom/android/server/wifi/nl80211/Nl80211Utils$DriverCapabilities;)V
    .registers 5

    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    iput-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    .line 318
    iput-object p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->scanCapabilities:Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;

    .line 319
    iput-object p3, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->wiphyFeatures:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;

    .line 320
    iput-object p4, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->driverCapabilities:Lcom/android/server/wifi/nl80211/Nl80211Utils$DriverCapabilities;

    return-void
.end method
