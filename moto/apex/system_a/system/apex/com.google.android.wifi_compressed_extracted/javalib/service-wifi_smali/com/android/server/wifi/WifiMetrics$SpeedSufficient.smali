.class public Lcom/android/server/wifi/WifiMetrics$SpeedSufficient;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field public Downstream:I

.field public Upstream:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 9772
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9779
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$SpeedSufficient;->Downstream:I

    .line 9780
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$SpeedSufficient;->Upstream:I

    return-void
.end method
