.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public enable80211AC:Z

.field public enable80211N:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 235
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211N:Z

    .line 240
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211AC:Z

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

    .line 250
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 253
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;

    .line 254
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211N:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211N:Z

    if-eq v2, v3, :cond_1a

    return v1

    .line 257
    :cond_1a
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211AC:Z

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211AC:Z

    if-eq p0, p1, :cond_21

    return v1

    :cond_21
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 265
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211N:Z

    .line 266
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211AC:Z

    .line 267
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 265
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.enable80211N = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 275
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211N:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 276
    const-string v1, ", .enable80211AC = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211AC:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 278
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 6

    .line 339
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211N:Z

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x1

    add-long/2addr p2, v0

    .line 340
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$HwModeParams;->enable80211AC:Z

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putBool(JZ)V

    return-void
.end method
