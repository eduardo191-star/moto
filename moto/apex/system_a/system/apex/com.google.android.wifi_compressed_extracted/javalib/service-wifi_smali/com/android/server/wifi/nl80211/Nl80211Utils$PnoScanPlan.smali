.class public Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;
.super Ljava/lang/Object;
.source "Nl80211Utils.java"


# instance fields
.field public intervalMs:I

.field public iterations:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 457
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 458
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;->intervalMs:I

    .line 459
    iput p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;->iterations:I

    return-void
.end method
