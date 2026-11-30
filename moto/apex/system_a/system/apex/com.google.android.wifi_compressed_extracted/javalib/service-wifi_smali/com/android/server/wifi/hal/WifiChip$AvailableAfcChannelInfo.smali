.class public Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;
.super Ljava/lang/Object;
.source "WifiChip.java"


# instance fields
.field public channelCfi:I

.field public globalOperatingClass:I

.field public maxEirpDbm:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 325
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 326
    iput v0, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->globalOperatingClass:I

    .line 327
    iput v0, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->channelCfi:I

    .line 328
    iput v0, p0, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->maxEirpDbm:I

    return-void
.end method
