.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

.field public encryptionType:I

.field public passphrase:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 756
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 760
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    const/4 v0, 0x0

    .line 764
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->encryptionType:I

    .line 769
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->passphrase:Ljava/lang/String;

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

    .line 779
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;

    if-eq v2, v3, :cond_11

    return v1

    .line 782
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;

    .line 783
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 786
    :cond_1e
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->encryptionType:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->encryptionType:I

    if-eq v2, v3, :cond_25

    return v1

    .line 789
    :cond_25
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->passphrase:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->passphrase:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_30

    return v1

    :cond_30
    return v0
.end method

.method public final hashCode()I
    .registers 3

    .line 797
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    .line 798
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->encryptionType:I

    .line 799
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->passphrase:Ljava/lang/String;

    .line 800
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 797
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 805
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.V1_0 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 808
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 809
    const-string v1, ", .encryptionType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 810
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->encryptionType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$EncryptionType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 811
    const-string v1, ", .passphrase = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 812
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->passphrase:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 813
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 814
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 881
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0x28

    add-long/2addr v0, p2

    .line 882
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->encryptionType:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x30

    add-long/2addr p2, v0

    .line 883
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->passphrase:Ljava/lang/String;

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putString(JLjava/lang/String;)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 857
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 858
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$NetworkParams;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 859
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
