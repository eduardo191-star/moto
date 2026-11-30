.class public final Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;
.super Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;
.source "TechnologyTransitioning.java"


# instance fields
.field private final value:B


# direct methods
.method private constructor <init>(B)V
    .registers 2

    .line 67
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;-><init>()V

    .line 68
    iput-byte p1, p0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;->value:B

    return-void
.end method

.method synthetic constructor <init>(BLcom/android/server/ranging/oob/packets/TechnologyTransitioning-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;-><init>(B)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 87
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;

    const/4 v2, 0x0

    if-eqz v1, :cond_1e

    check-cast p1, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;

    .line 88
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;->value:B

    .line 89
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    iget-byte p1, p1, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;->value:B

    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p1

    .line 88
    invoke-static {p0, p1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result p0

    if-nez p0, :cond_1e

    return v0

    :cond_1e
    return v2
.end method

.method public hashCode()I
    .registers 1

    .line 95
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;->value:B

    invoke-static {p0}, Ljava/lang/Byte;->hashCode(B)I

    move-result p0

    return p0
.end method

.method public toByte()B
    .registers 1

    .line 73
    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;->value:B

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TechnologyTransitioning.Reserved(0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte p0, p0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;->value:B

    .line 80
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
