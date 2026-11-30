.class public Lcom/android/ranging/uwb/backend/internal/UwbAddress;
.super Ljava/lang/Object;
.source "UwbAddress.java"


# instance fields
.field private final mAddressBytes:[B

.field private final mAddressingMode:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;


# direct methods
.method private constructor <init>(Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;[B)V
    .registers 3

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->mAddressingMode:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    .line 50
    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->mAddressBytes:[B

    return-void
.end method

.method public static fromBytes([B)Lcom/android/ranging/uwb/backend/internal/UwbAddress;
    .registers 3

    .line 55
    array-length v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_c

    .line 56
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    sget-object v1, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;->SHORT:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    invoke-direct {v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;-><init>(Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;[B)V

    return-object v0

    .line 59
    :cond_c
    array-length v0, p0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_19

    .line 60
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    sget-object v1, Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;->EXTENDED:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    invoke-direct {v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;-><init>(Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;[B)V

    return-object v0

    .line 63
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    array-length p0, p0

    .line 67
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 64
    const-string v1, "the address length only can be 2 bytes (SHORT) or 8 bytes (EXTENDED), passed in %d bytes"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static generateRandomByteArray(ILjava/security/SecureRandom;)[B
    .registers 3

    .line 99
    new-array p0, p0, [B

    .line 101
    :cond_2
    invoke-virtual {p1, p0}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 102
    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->isForbiddenAddress([B)Z

    move-result v0

    if-nez v0, :cond_2

    return-object p0
.end method

.method public static getRandomizedShortAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;
    .registers 2

    .line 108
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    const/4 v1, 0x2

    .line 109
    invoke-static {v1, v0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->generateRandomByteArray(ILjava/security/SecureRandom;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->fromBytes([B)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v0

    return-object v0
.end method

.method private static isForbiddenAddress([B)Z
    .registers 3

    .line 119
    array-length v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    .line 120
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->getShortForbiddenAddress()[B

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    .line 122
    :cond_d
    invoke-static {}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->getExtendedForbiddenAddress()[B

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 162
    instance-of v0, p1, Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 163
    check-cast p1, Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    .line 164
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->mAddressingMode:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->getAddressingMode()Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/x/ranging/com/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->mAddressBytes:[B

    .line 165
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 p0, 0x1

    return p0

    :cond_21
    return v1
.end method

.method public getAddressingMode()Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->mAddressingMode:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 173
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->mAddressingMode:Lcom/android/ranging/uwb/backend/internal/UwbAddress$AddressingMode;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->mAddressBytes:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/base/Objects;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toBytes()[B
    .registers 1

    .line 132
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->mAddressBytes:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public toHexString()Ljava/lang/String;
    .registers 6

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0X"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 147
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->mAddressBytes:[B

    array-length v1, p0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_23

    aget-byte v3, p0, v2

    .line 148
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02X"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 151
    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 157
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toHexString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
