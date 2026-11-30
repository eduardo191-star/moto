.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;
.super Ljava/lang/Object;
.source "WifiChannelStats.java"


# instance fields
.field public ccaBusyTimeInMs:I

.field public channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

.field public onTimeInMs:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->onTimeInMs:I

    .line 16
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->ccaBusyTimeInMs:I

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

    .line 26
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;

    if-eq v2, v3, :cond_11

    return v1

    .line 29
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;

    .line 30
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 33
    :cond_1e
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->onTimeInMs:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->onTimeInMs:I

    if-eq v2, v3, :cond_25

    return v1

    .line 36
    :cond_25
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->ccaBusyTimeInMs:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->ccaBusyTimeInMs:I

    if-eq p0, p1, :cond_2c

    return v1

    :cond_2c
    return v0
.end method

.method public final hashCode()I
    .registers 3

    .line 44
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    .line 45
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->onTimeInMs:I

    .line 46
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->ccaBusyTimeInMs:I

    .line 47
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 44
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 92
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0x10

    add-long/2addr v0, p3

    .line 93
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->onTimeInMs:I

    const-wide/16 v0, 0x14

    add-long/2addr p3, v0

    .line 94
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->ccaBusyTimeInMs:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.channel = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 55
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 56
    const-string v1, ", .onTimeInMs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->onTimeInMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 58
    const-string v1, ", .ccaBusyTimeInMs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->ccaBusyTimeInMs:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 60
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
