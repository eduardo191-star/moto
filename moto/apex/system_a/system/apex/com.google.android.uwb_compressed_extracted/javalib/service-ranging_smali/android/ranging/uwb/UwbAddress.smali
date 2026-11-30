.class public final Landroid/ranging/uwb/UwbAddress;
.super Ljava/lang/Object;
.source "UwbAddress.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;

.field private static final sExtendedForbiddenUwbAddress:[B

.field private static final sShortForbiddenUwbAddress:[B


# instance fields
.field private final mAddressBytes:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x2

    .line 38
    new-array v0, v0, [B

    fill-array-data v0, :array_1a

    sput-object v0, Landroid/ranging/uwb/UwbAddress;->sShortForbiddenUwbAddress:[B

    const/16 v0, 0x8

    .line 39
    new-array v0, v0, [B

    fill-array-data v0, :array_20

    sput-object v0, Landroid/ranging/uwb/UwbAddress;->sExtendedForbiddenUwbAddress:[B

    .line 162
    new-instance v0, Landroid/ranging/uwb/UwbAddress$1;

    invoke-direct {v0}, Landroid/ranging/uwb/UwbAddress$1;-><init>()V

    sput-object v0, Landroid/ranging/uwb/UwbAddress;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void

    nop

    :array_1a
    .array-data 1
        -0x1t
        -0x1t
    .end array-data

    nop

    :array_20
    .array-data 1
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data
.end method

.method private constructor <init>([B)V
    .registers 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Landroid/ranging/uwb/UwbAddress;->mAddressBytes:[B

    return-void
.end method

.method public static createRandomShortAddress()Landroid/ranging/uwb/UwbAddress;
    .registers 2

    .line 84
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    const/4 v1, 0x2

    .line 85
    invoke-static {v1, v0}, Landroid/ranging/uwb/UwbAddress;->generateRandomByteArray(ILjava/security/SecureRandom;)[B

    move-result-object v0

    invoke-static {v0}, Landroid/ranging/uwb/UwbAddress;->fromBytes([B)Landroid/ranging/uwb/UwbAddress;

    move-result-object v0

    return-object v0
.end method

.method public static fromBytes([B)Landroid/ranging/uwb/UwbAddress;
    .registers 4

    .line 70
    array-length v0, p0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1f

    array-length v0, p0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_a

    goto :goto_1f

    .line 72
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    array-length p0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid UwbAddress length "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 74
    :cond_1f
    :goto_1f
    new-instance v0, Landroid/ranging/uwb/UwbAddress;

    invoke-direct {v0, p0}, Landroid/ranging/uwb/UwbAddress;-><init>([B)V

    return-object v0
.end method

.method private static generateRandomByteArray(ILjava/security/SecureRandom;)[B
    .registers 3

    .line 102
    new-array p0, p0, [B

    .line 104
    :cond_2
    invoke-virtual {p1, p0}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 105
    invoke-static {p0}, Landroid/ranging/uwb/UwbAddress;->isForbiddenAddress([B)Z

    move-result v0

    if-nez v0, :cond_2

    return-object p0
.end method

.method private static isForbiddenAddress([B)Z
    .registers 3

    .line 110
    array-length v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    .line 111
    sget-object v0, Landroid/ranging/uwb/UwbAddress;->sShortForbiddenUwbAddress:[B

    invoke-static {p0, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    .line 113
    :cond_b
    sget-object v0, Landroid/ranging/uwb/UwbAddress;->sExtendedForbiddenUwbAddress:[B

    invoke-static {p0, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 140
    instance-of v0, p1, Landroid/ranging/uwb/UwbAddress;

    if-eqz v0, :cond_11

    .line 141
    iget-object p0, p0, Landroid/ranging/uwb/UwbAddress;->mAddressBytes:[B

    check-cast p1, Landroid/ranging/uwb/UwbAddress;

    invoke-virtual {p1}, Landroid/ranging/uwb/UwbAddress;->getAddressBytes()[B

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method public getAddressBytes()[B
    .registers 1

    .line 125
    iget-object p0, p0, Landroid/ranging/uwb/UwbAddress;->mAddressBytes:[B

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 148
    iget-object p0, p0, Landroid/ranging/uwb/UwbAddress;->mAddressBytes:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 132
    iget-object p0, p0, Landroid/ranging/uwb/UwbAddress;->mAddressBytes:[B

    array-length v1, p0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_23

    aget-byte v3, p0, v2

    .line 133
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

    .line 135
    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 158
    iget-object p2, p0, Landroid/ranging/uwb/UwbAddress;->mAddressBytes:[B

    array-length p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 159
    iget-object p0, p0, Landroid/ranging/uwb/UwbAddress;->mAddressBytes:[B

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    return-void
.end method
