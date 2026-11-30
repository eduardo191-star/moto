.class public Lcom/android/server/wifi/WifiMetrics$LinkMetrics;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private mLinkUsageState:I

.field private mTotalBeaconRx:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 686
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 687
    iput-wide v0, p0, Lcom/android/server/wifi/WifiMetrics$LinkMetrics;->mTotalBeaconRx:J

    const/4 v0, 0x0

    .line 688
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$LinkMetrics;->mLinkUsageState:I

    return-void
.end method


# virtual methods
.method public getLinkUsageState()I
    .registers 1

    .line 703
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$LinkMetrics;->mLinkUsageState:I

    return p0
.end method

.method public getTotalBeaconRx()J
    .registers 3

    .line 693
    iget-wide v0, p0, Lcom/android/server/wifi/WifiMetrics$LinkMetrics;->mTotalBeaconRx:J

    return-wide v0
.end method

.method public setLinkUsageState(I)V
    .registers 2

    .line 709
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$LinkMetrics;->mLinkUsageState:I

    return-void
.end method

.method public setTotalBeaconRx(J)V
    .registers 3

    .line 698
    iput-wide p1, p0, Lcom/android/server/wifi/WifiMetrics$LinkMetrics;->mTotalBeaconRx:J

    return-void
.end method
