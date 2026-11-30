.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

.field public enableEdmg:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    const/4 v0, 0x0

    .line 161
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->enableEdmg:Z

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

    .line 171
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 174
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;

    .line 175
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 178
    :cond_1e
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->enableEdmg:Z

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->enableEdmg:Z

    if-eq p0, p1, :cond_25

    return v1

    :cond_25
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 186
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    .line 187
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->enableEdmg:Z

    .line 188
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 186
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.V1_2 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 196
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 197
    const-string v1, ", .enableEdmg = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->enableEdmg:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 199
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 6

    .line 260
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$HwModeParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0x6

    add-long/2addr p2, v0

    .line 261
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapd$HwModeParams;->enableEdmg:Z

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putBool(JZ)V

    return-void
.end method
