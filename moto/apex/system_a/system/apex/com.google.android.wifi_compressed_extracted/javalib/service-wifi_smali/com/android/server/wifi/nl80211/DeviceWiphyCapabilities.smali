.class public final Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;
.super Ljava/lang/Object;
.source "DeviceWiphyCapabilities.java"


# instance fields
.field private m80211acSupported:Z

.field private m80211axSupported:Z

.field private m80211beSupported:Z

.field private m80211nSupported:Z

.field private mChannelWidth160MhzSupported:Z

.field private mChannelWidth320MhzSupported:Z

.field private mChannelWidth80p80MhzSupported:Z

.field private mMaxNumberAkms:I

.field private mMaxNumberRxSpatialStreams:I

.field private mMaxNumberTxSpatialStreams:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211nSupported:Z

    .line 58
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211acSupported:Z

    .line 59
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211axSupported:Z

    .line 60
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211beSupported:Z

    .line 61
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth160MhzSupported:Z

    .line 62
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth80p80MhzSupported:Z

    .line 63
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth320MhzSupported:Z

    const/4 v0, 0x1

    .line 64
    iput v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberTxSpatialStreams:I

    .line 65
    iput v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberRxSpatialStreams:I

    .line 66
    iput v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberAkms:I

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;)V
    .registers 5

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 72
    invoke-virtual {p1, v0}, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211nSupported:Z

    const/4 v1, 0x5

    .line 74
    invoke-virtual {p1, v1}, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211acSupported:Z

    const/4 v2, 0x6

    .line 76
    invoke-virtual {p1, v2}, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211axSupported:Z

    const/16 v2, 0x8

    .line 78
    invoke-virtual {p1, v2}, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211beSupported:Z

    const/4 v2, 0x3

    .line 80
    invoke-virtual {p1, v2}, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->isChannelWidthSupported(I)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth160MhzSupported:Z

    .line 82
    invoke-virtual {p1, v0}, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->isChannelWidthSupported(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth80p80MhzSupported:Z

    .line 84
    invoke-virtual {p1, v1}, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->isChannelWidthSupported(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth320MhzSupported:Z

    .line 86
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->getMaxNumberTxSpatialStreams()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberTxSpatialStreams:I

    .line 87
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->getMaxNumberRxSpatialStreams()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberRxSpatialStreams:I

    .line 88
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 89
    invoke-virtual {p1}, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->getMaxNumberAkms()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberAkms:I

    :cond_4b
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 252
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 255
    :cond_a
    check-cast p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    .line 257
    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211nSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211nSupported:Z

    if-ne v1, v3, :cond_49

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211acSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211acSupported:Z

    if-ne v1, v3, :cond_49

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211axSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211axSupported:Z

    if-ne v1, v3, :cond_49

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211beSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211beSupported:Z

    if-ne v1, v3, :cond_49

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth160MhzSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth160MhzSupported:Z

    if-ne v1, v3, :cond_49

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth80p80MhzSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth80p80MhzSupported:Z

    if-ne v1, v3, :cond_49

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth320MhzSupported:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth320MhzSupported:Z

    if-ne v1, v3, :cond_49

    iget v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberTxSpatialStreams:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberTxSpatialStreams:I

    if-ne v1, v3, :cond_49

    iget v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberRxSpatialStreams:I

    iget v3, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberRxSpatialStreams:I

    if-ne v1, v3, :cond_49

    iget p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberAkms:I

    iget p1, p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberAkms:I

    if-ne p0, p1, :cond_49

    return v0

    :cond_49
    return v2
.end method

.method public getMaxNumberAkms()I
    .registers 1

    .line 238
    iget p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberAkms:I

    return p0
.end method

.method public getMaxNumberRxSpatialStreams()I
    .registers 1

    .line 221
    iget p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberRxSpatialStreams:I

    return p0
.end method

.method public getMaxNumberTxSpatialStreams()I
    .registers 1

    .line 203
    iget p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberTxSpatialStreams:I

    return p0
.end method

.method public hashCode()I
    .registers 12

    .line 272
    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211nSupported:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211acSupported:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211axSupported:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211beSupported:Z

    .line 273
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth160MhzSupported:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth80p80MhzSupported:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth320MhzSupported:Z

    .line 274
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iget v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberTxSpatialStreams:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberRxSpatialStreams:I

    .line 275
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberAkms:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array/range {v1 .. v10}, [Ljava/lang/Object;

    move-result-object p0

    .line 272
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isChannelWidthSupported(I)Z
    .registers 5

    const/4 v0, 0x1

    if-eqz p1, :cond_50

    const/4 v1, 0x0

    if-eq p1, v0, :cond_3e

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2f

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2c

    const/4 v0, 0x4

    if-eq p1, v0, :cond_29

    const/4 v0, 0x5

    if-eq p1, v0, :cond_26

    .line 167
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "isChannelWidthSupported called with invalid channel width: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DeviceWiphyCapabilities"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 165
    :cond_26
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth320MhzSupported:Z

    return p0

    .line 163
    :cond_29
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth80p80MhzSupported:Z

    return p0

    .line 161
    :cond_2c
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth160MhzSupported:Z

    return p0

    .line 159
    :cond_2f
    iget-boolean p1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211acSupported:Z

    if-nez p1, :cond_3d

    iget-boolean p1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211axSupported:Z

    if-nez p1, :cond_3d

    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211beSupported:Z

    if-eqz p0, :cond_3c

    goto :goto_3d

    :cond_3c
    return v1

    :cond_3d
    :goto_3d
    return v0

    .line 156
    :cond_3e
    iget-boolean p1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211nSupported:Z

    if-nez p1, :cond_50

    iget-boolean p1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211acSupported:Z

    if-nez p1, :cond_50

    iget-boolean p1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211axSupported:Z

    if-nez p1, :cond_50

    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211beSupported:Z

    if-eqz p0, :cond_4f

    goto :goto_50

    :cond_4f
    return v1

    :cond_50
    :goto_50
    return v0
.end method

.method public isWifiStandardSupported(I)Z
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_31

    const/16 v0, 0x8

    if-eq p1, v0, :cond_2e

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2b

    const/4 v0, 0x5

    if-eq p1, v0, :cond_28

    const/4 v0, 0x6

    if-eq p1, v0, :cond_25

    .line 113
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "isWifiStandardSupported called with invalid standard: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DeviceWiphyCapabilities"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 109
    :cond_25
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211axSupported:Z

    return p0

    .line 107
    :cond_28
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211acSupported:Z

    return p0

    .line 105
    :cond_2b
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211nSupported:Z

    return p0

    .line 111
    :cond_2e
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211beSupported:Z

    return p0

    :cond_31
    return v0
.end method

.method public setChannelWidthSupported(IZ)V
    .registers 4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_23

    const/4 v0, 0x4

    if-eq p1, v0, :cond_20

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1d

    .line 192
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "setChannelWidthSupported called with Invalid channel width: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DeviceWiphyCapabilities"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 189
    :cond_1d
    iput-boolean p2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth320MhzSupported:Z

    return-void

    .line 186
    :cond_20
    iput-boolean p2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth80p80MhzSupported:Z

    return-void

    .line 183
    :cond_23
    iput-boolean p2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth160MhzSupported:Z

    return-void
.end method

.method public setMaxNumberAkms(I)V
    .registers 2

    .line 245
    iput p1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberAkms:I

    return-void
.end method

.method public setMaxNumberRxSpatialStreams(I)V
    .registers 2

    .line 230
    iput p1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberRxSpatialStreams:I

    return-void
.end method

.method public setMaxNumberTxSpatialStreams(I)V
    .registers 2

    .line 212
    iput p1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberTxSpatialStreams:I

    return-void
.end method

.method public setWifiStandardSupport(IZ)V
    .registers 4

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2a

    const/4 v0, 0x5

    if-eq p1, v0, :cond_27

    const/4 v0, 0x6

    if-eq p1, v0, :cond_24

    const/16 v0, 0x8

    if-eq p1, v0, :cond_21

    .line 140
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "setWifiStandardSupport called with invalid standard: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DeviceWiphyCapabilities"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 137
    :cond_21
    iput-boolean p2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211beSupported:Z

    return-void

    .line 134
    :cond_24
    iput-boolean p2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211axSupported:Z

    return-void

    .line 131
    :cond_27
    iput-boolean p2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211acSupported:Z

    return-void

    .line 128
    :cond_2a
    iput-boolean p2, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211nSupported:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DeviceWiphyCapabilities{80211nSupported="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 282
    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211nSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 283
    const-string v1, ", 80211acSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211acSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 284
    const-string v1, ", 80211axSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211axSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 285
    const-string v1, ", 80211beSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->m80211beSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 286
    const-string v1, ", channelWidth160MhzSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth160MhzSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 287
    const-string v1, ", channelWidth80p80MhzSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth80p80MhzSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 288
    const-string v1, ", channelWidth320MhzSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mChannelWidth320MhzSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 289
    const-string v1, ", maxNumberTxSpatialStreams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberTxSpatialStreams:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 290
    const-string v1, ", maxNumberRxSpatialStreams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberRxSpatialStreams:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 291
    const-string v1, ", maxNumberAkms="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->mMaxNumberAkms:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    .line 292
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 293
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
