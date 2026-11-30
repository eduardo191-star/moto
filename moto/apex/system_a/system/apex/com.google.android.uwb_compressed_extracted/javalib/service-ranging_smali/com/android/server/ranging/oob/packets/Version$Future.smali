.class public final Lcom/android/server/ranging/oob/packets/Version$Future;
.super Lcom/android/server/ranging/oob/packets/Version;
.source "Version.java"


# instance fields
.field private final value:B


# direct methods
.method private constructor <init>(B)V
    .registers 2

    .line 64
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Version;-><init>()V

    .line 65
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/Version$Future;->value:B

    return-void
.end method

.method synthetic constructor <init>(BLcom/android/server/ranging/oob/packets/Version-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Version$Future;-><init>(B)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 81
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/Version$Future;

    const/4 v2, 0x0

    if-eqz v1, :cond_1e

    check-cast p1, Lcom/android/server/ranging/oob/packets/Version$Future;

    .line 82
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/Version$Future;->value:B

    .line 83
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    iget-byte p1, p1, Lcom/android/server/ranging/oob/packets/Version$Future;->value:B

    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p1

    .line 82
    invoke-static {p0, p1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result p0

    if-nez p0, :cond_1e

    return v0

    :cond_1e
    return v2
.end method

.method public hashCode()I
    .registers 1

    .line 89
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/Version$Future;->value:B

    invoke-static {p0}, Ljava/lang/Byte;->hashCode(B)I

    move-result p0

    return p0
.end method

.method public toByte()B
    .registers 1

    .line 70
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/Version$Future;->value:B

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Version.Future(0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/Version$Future;->value:B

    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
