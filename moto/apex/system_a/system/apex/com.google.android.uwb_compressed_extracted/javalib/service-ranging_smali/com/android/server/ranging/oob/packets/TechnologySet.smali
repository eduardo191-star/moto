.class public final Lcom/android/server/ranging/oob/packets/TechnologySet;
.super Ljava/lang/Object;
.source "TechnologySet.java"


# instance fields
.field protected final bleCs:Z

.field protected final bleRssi:Z

.field protected final uwb:Z

.field protected final wifiNanRtt:Z

.field protected final wifiPd:Z


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;)V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->uwb:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->uwb:Z

    .line 20
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->bleCs:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleCs:Z

    .line 21
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->wifiNanRtt:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiNanRtt:Z

    .line 22
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->bleRssi:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleRssi:Z

    .line 23
    iget-boolean p1, p1, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->wifiPd:Z

    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiPd:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;Lcom/android/server/ranging/oob/packets/TechnologySet-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/TechnologySet;-><init>(Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method protected static fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/TechnologySet;
    .registers 5

    .line 31
    new-instance v0, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;-><init>()V

    .line 32
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    .line 33
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    int-to-byte v1, v1

    const/4 v3, 0x0

    if-eqz v1, :cond_15

    move v1, v2

    goto :goto_16

    :cond_15
    move v1, v3

    :goto_16
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setUwb(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    .line 34
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    ushr-int/2addr v1, v2

    and-int/2addr v1, v2

    int-to-byte v1, v1

    if-eqz v1, :cond_24

    move v1, v2

    goto :goto_25

    :cond_24
    move v1, v3

    :goto_25
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setBleCs(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    .line 35
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    ushr-int/lit8 v1, v1, 0x2

    and-int/2addr v1, v2

    int-to-byte v1, v1

    if-eqz v1, :cond_34

    move v1, v2

    goto :goto_35

    :cond_34
    move v1, v3

    :goto_35
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setWifiNanRtt(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    .line 36
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v1

    ushr-int/lit8 v1, v1, 0x3

    and-int/2addr v1, v2

    int-to-byte v1, v1

    if-eqz v1, :cond_44

    move v1, v2

    goto :goto_45

    :cond_44
    move v1, v3

    :goto_45
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setBleRssi(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    .line 37
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    ushr-int/lit8 p0, p0, 0x5

    and-int/2addr p0, v2

    int-to-byte p0, p0

    if-eqz p0, :cond_53

    goto :goto_54

    :cond_53
    move v2, v3

    :goto_54
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->setWifiPd(Z)Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;

    .line 38
    invoke-virtual {v0}, Lcom/android/server/ranging/oob/packets/TechnologySet$Builder;->build()Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 113
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/TechnologySet;

    const/4 v2, 0x0

    if-eqz v1, :cond_2a

    check-cast p1, Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 114
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->uwb:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/TechnologySet;->uwb:Z

    if-ne v1, v3, :cond_2a

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleCs:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleCs:Z

    if-ne v1, v3, :cond_2a

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiNanRtt:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiNanRtt:Z

    if-ne v1, v3, :cond_2a

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleRssi:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleRssi:Z

    if-ne v1, v3, :cond_2a

    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiPd:Z

    iget-boolean p1, p1, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiPd:Z

    if-ne p0, p1, :cond_2a

    return v0

    :cond_2a
    return v2
.end method

.method public getBleCs()Z
    .registers 1

    .line 68
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleCs:Z

    return p0
.end method

.method public getBleRssi()Z
    .registers 1

    .line 76
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleRssi:Z

    return p0
.end method

.method public getUwb()Z
    .registers 1

    .line 64
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->uwb:Z

    return p0
.end method

.method public getWifiNanRtt()Z
    .registers 1

    .line 72
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiNanRtt:Z

    return p0
.end method

.method public getWifiPd()Z
    .registers 1

    .line 80
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiPd:Z

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 123
    iget-boolean v0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->uwb:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 124
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleCs:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 125
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiNanRtt:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 126
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleRssi:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 127
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiPd:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 4

    .line 42
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 45
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->uwb:Z

    .line 46
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleCs:Z

    shl-int/lit8 v2, v2, 0x1

    or-int/2addr v1, v2

    .line 47
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiNanRtt:Z

    shl-int/lit8 v2, v2, 0x2

    or-int/2addr v1, v2

    .line 48
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleRssi:Z

    shl-int/lit8 v2, v2, 0x3

    or-int/2addr v1, v2

    .line 50
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiPd:Z

    shl-int/lit8 p0, p0, 0x5

    or-int/2addr p0, v1

    int-to-short p0, p0

    .line 43
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 52
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TechnologySet{ uwb[1]="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 87
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->uwb:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bleCs[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleCs:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", wifiNanRtt[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiNanRtt:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bleRssi[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->bleRssi:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reserved[1]=..., wifiPd[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/TechnologySet;->wifiPd:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", reserved[10]=..., }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method
