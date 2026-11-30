.class public Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;
.super Ljava/lang/Object;
.source "Nl80211Utils.java"


# instance fields
.field public final maxMatchSets:I

.field public final maxNumScanPlans:I

.field public final maxNumScanSsids:I

.field public final maxNumSchedScanSsids:I

.field public final maxScanPlanIntervalSeconds:I

.field public final maxScanPlanIterations:I


# direct methods
.method public constructor <init>(IIIIII)V
    .registers 7

    .line 281
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 282
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxNumScanSsids:I

    .line 283
    iput p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxNumSchedScanSsids:I

    .line 284
    iput p3, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxMatchSets:I

    .line 285
    iput p4, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxNumScanPlans:I

    .line 286
    iput p5, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxScanPlanIntervalSeconds:I

    .line 287
    iput p6, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxScanPlanIterations:I

    return-void
.end method
