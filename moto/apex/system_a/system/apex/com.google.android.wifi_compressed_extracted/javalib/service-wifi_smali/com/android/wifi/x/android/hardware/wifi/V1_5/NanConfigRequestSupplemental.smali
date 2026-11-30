.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;
.super Ljava/lang/Object;
.source "NanConfigRequestSupplemental.java"


# instance fields
.field public V1_2:Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

.field public enableInstantCommunicationMode:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->enableInstantCommunicationMode:Z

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

    .line 22
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;

    if-eq v2, v3, :cond_11

    return v1

    .line 25
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;

    .line 26
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 29
    :cond_1e
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->enableInstantCommunicationMode:Z

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->enableInstantCommunicationMode:Z

    if-eq p0, p1, :cond_25

    return v1

    :cond_25
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    .line 38
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->enableInstantCommunicationMode:Z

    .line 39
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 37
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.V1_2 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 48
    const-string v1, ", .enableInstantCommunicationMode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->enableInstantCommunicationMode:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 50
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 6

    .line 111
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->V1_2:Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0xc

    add-long/2addr p2, v0

    .line 112
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->enableInstantCommunicationMode:Z

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putBool(JZ)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 87
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 88
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/NanConfigRequestSupplemental;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 89
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
