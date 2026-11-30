.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;
.super Ljava/lang/Object;
.source "NanDataPathSecurityConfig.java"


# instance fields
.field public cipherType:I

.field public passphrase:Ljava/util/ArrayList;

.field public pmk:[B

.field public scid:[B

.field public securityType:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    .line 16
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->cipherType:I

    const/16 v0, 0x20

    .line 22
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->pmk:[B

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    const/16 v0, 0x10

    .line 37
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->scid:[B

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

    .line 47
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    if-eq v2, v3, :cond_11

    return v1

    .line 50
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    .line 51
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 54
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->cipherType:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->cipherType:I

    if-eq v2, v3, :cond_21

    return v1

    .line 57
    :cond_21
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->pmk:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->pmk:[B

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    return v1

    .line 60
    :cond_2c
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_37

    return v1

    .line 63
    :cond_37
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->scid:[B

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->scid:[B

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_42

    return v1

    :cond_42
    return v0
.end method

.method public final hashCode()I
    .registers 5

    .line 71
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    .line 72
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->cipherType:I

    .line 73
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->pmk:[B

    .line 74
    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    .line 75
    invoke-static {v3}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->scid:[B

    .line 76
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 71
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.securityType = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 84
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathSecurityType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    const-string v1, ", .cipherType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->cipherType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCipherSuiteType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    const-string v1, ", .pmk = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->pmk:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    const-string v1, ", .passphrase = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 91
    const-string v1, ", .scid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->scid:[B

    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 13

    .line 177
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->securityType:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 178
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->cipherType:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x8

    add-long/2addr v0, p2

    .line 181
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->pmk:[B

    .line 183
    const-string v3, "Array element is not of the expected length"

    if-eqz v2, :cond_65

    array-length v4, v2

    const/16 v5, 0x20

    if-ne v4, v5, :cond_65

    .line 187
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    .line 191
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x28

    add-long/2addr v1, p2

    const-wide/16 v4, 0x30

    add-long/2addr v4, p2

    .line 192
    invoke-virtual {p1, v4, v5, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v4, 0x34

    add-long/2addr v4, p2

    const/4 v6, 0x0

    .line 193
    invoke-virtual {p1, v4, v5, v6}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 194
    new-instance v4, Landroid/os/HwBlob;

    invoke-direct {v4, v0}, Landroid/os/HwBlob;-><init>(I)V

    :goto_39
    if-ge v6, v0, :cond_4e

    int-to-long v7, v6

    .line 196
    iget-object v5, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->passphrase:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Byte;

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    invoke-virtual {v4, v7, v8, v5}, Landroid/os/HwBlob;->putInt8(JB)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_39

    .line 198
    :cond_4e
    invoke-virtual {p1, v1, v2, v4}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    const-wide/16 v0, 0x38

    add-long/2addr p2, v0

    .line 202
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->scid:[B

    if-eqz p0, :cond_61

    .line 204
    array-length v0, p0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_61

    .line 208
    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    return-void

    .line 205
    :cond_61
    invoke-static {v3}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 184
    :cond_65
    invoke-static {v3}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
