.class public Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;
.super Ljava/lang/Object;
.source "WifiNative.java"


# instance fields
.field public apTidToLinkMapNegotiationSupported:Z

.field public channelBandwidth:I

.field public is11bMode:Z

.field public maxNumberRxSpatialStreams:I

.field public maxNumberTxSpatialStreams:I

.field public vendorData:Ljava/util/List;

.field public wifiStandard:I


# direct methods
.method constructor <init>()V
    .registers 3

    .line 4297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 4298
    iput v0, p0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    .line 4299
    iput v0, p0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->channelBandwidth:I

    const/4 v1, 0x1

    .line 4300
    iput v1, p0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberTxSpatialStreams:I

    .line 4301
    iput v1, p0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberRxSpatialStreams:I

    .line 4302
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->is11bMode:Z

    .line 4303
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->vendorData:Ljava/util/List;

    return-void
.end method
