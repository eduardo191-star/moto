.class public Lcom/android/server/wifi/WifiMetrics$Speeds;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field public DownstreamKbps:I

.field public UpstreamKbps:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 9731
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 9732
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$Speeds;->DownstreamKbps:I

    .line 9733
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$Speeds;->UpstreamKbps:I

    return-void
.end method
