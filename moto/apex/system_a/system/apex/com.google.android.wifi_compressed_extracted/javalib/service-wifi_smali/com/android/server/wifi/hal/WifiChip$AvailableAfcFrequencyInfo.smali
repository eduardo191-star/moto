.class public Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;
.super Ljava/lang/Object;
.source "WifiChip.java"


# instance fields
.field public endFrequencyMhz:I

.field public maxPsdDbmPerMhz:I

.field public startFrequencyMhz:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 317
    iput v0, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->startFrequencyMhz:I

    .line 318
    iput v0, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->endFrequencyMhz:I

    .line 319
    iput v0, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->maxPsdDbmPerMhz:I

    return-void
.end method
