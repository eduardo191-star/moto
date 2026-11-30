.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;
.super Ljava/lang/Object;
.source "RttCapabilities.java"


# instance fields
.field public bwSupport:I

.field public lciSupported:Z

.field public lcrSupported:Z

.field public mcVersion:B

.field public preambleSupport:I

.field public responderSupported:Z

.field public rttFtmSupported:Z

.field public rttOneSidedSupported:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttOneSidedSupported:Z

    .line 12
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttFtmSupported:Z

    .line 16
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lciSupported:Z

    .line 20
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lcrSupported:Z

    .line 24
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->responderSupported:Z

    .line 39
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->mcVersion:B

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

    .line 49
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;

    if-eq v2, v3, :cond_11

    return v1

    .line 52
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;

    .line 53
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttOneSidedSupported:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttOneSidedSupported:Z

    if-eq v2, v3, :cond_1a

    return v1

    .line 56
    :cond_1a
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttFtmSupported:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttFtmSupported:Z

    if-eq v2, v3, :cond_21

    return v1

    .line 59
    :cond_21
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lciSupported:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lciSupported:Z

    if-eq v2, v3, :cond_28

    return v1

    .line 62
    :cond_28
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lcrSupported:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lcrSupported:Z

    if-eq v2, v3, :cond_2f

    return v1

    .line 65
    :cond_2f
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->responderSupported:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->responderSupported:Z

    if-eq v2, v3, :cond_36

    return v1

    .line 68
    :cond_36
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->preambleSupport:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->preambleSupport:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_49

    return v1

    .line 71
    :cond_49
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->bwSupport:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->bwSupport:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5c

    return v1

    .line 74
    :cond_5c
    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->mcVersion:B

    iget-byte p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->mcVersion:B

    if-eq p0, p1, :cond_63

    return v1

    :cond_63
    return v0
.end method

.method public final hashCode()I
    .registers 10

    .line 82
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttOneSidedSupported:Z

    .line 83
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttFtmSupported:Z

    .line 84
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lciSupported:Z

    .line 85
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lcrSupported:Z

    .line 86
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->responderSupported:Z

    .line 87
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->preambleSupport:I

    .line 88
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->bwSupport:I

    .line 89
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->mcVersion:B

    .line 90
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    .line 82
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 145
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttOneSidedSupported:Z

    const-wide/16 v0, 0x1

    add-long/2addr v0, p3

    .line 146
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttFtmSupported:Z

    const-wide/16 v0, 0x2

    add-long/2addr v0, p3

    .line 147
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lciSupported:Z

    const-wide/16 v0, 0x3

    add-long/2addr v0, p3

    .line 148
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lcrSupported:Z

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 149
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->responderSupported:Z

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 150
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->preambleSupport:I

    const-wide/16 v0, 0xc

    add-long/2addr v0, p3

    .line 151
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->bwSupport:I

    const-wide/16 v0, 0x10

    add-long/2addr p3, v0

    .line 152
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p1

    iput-byte p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->mcVersion:B

    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0x14

    .line 118
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 119
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.rttOneSidedSupported = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 98
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttOneSidedSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 99
    const-string v1, ", .rttFtmSupported = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttFtmSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 101
    const-string v1, ", .lciSupported = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lciSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 103
    const-string v1, ", .lcrSupported = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lcrSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 105
    const-string v1, ", .responderSupported = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->responderSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 107
    const-string v1, ", .preambleSupport = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->preambleSupport:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttPreamble;->dumpBitfield(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    const-string v1, ", .bwSupport = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->bwSupport:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttBw;->dumpBitfield(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    const-string v1, ", .mcVersion = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->mcVersion:B

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 113
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
