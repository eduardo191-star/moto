.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public acsChannelRanges:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 208
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 216
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;->acsChannelRanges:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 226
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 229
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;

    .line 230
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;->acsChannelRanges:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;->acsChannelRanges:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1e

    return v1

    :cond_1e
    return v0
.end method

.method public final hashCode()I
    .registers 1

    .line 238
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;->acsChannelRanges:Ljava/util/ArrayList;

    .line 239
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 238
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.acsChannelRanges = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 247
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;->acsChannelRanges:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 248
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 10

    .line 321
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;->acsChannelRanges:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x8

    add-long/2addr v1, p2

    .line 322
    invoke-virtual {p1, v1, v2, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v1, 0xc

    add-long/2addr v1, p2

    const/4 v3, 0x0

    .line 323
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 324
    new-instance v1, Landroid/os/HwBlob;

    mul-int/lit8 v2, v0, 0x8

    invoke-direct {v1, v2}, Landroid/os/HwBlob;-><init>(I)V

    :goto_1a
    if-ge v3, v0, :cond_2d

    .line 326
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$ChannelParams;->acsChannelRanges:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$AcsChannelRange;

    mul-int/lit8 v4, v3, 0x8

    int-to-long v4, v4

    invoke-virtual {v2, v1, v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapd$AcsChannelRange;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 328
    :cond_2d
    invoke-virtual {p1, p2, p3, v1}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    return-void
.end method
