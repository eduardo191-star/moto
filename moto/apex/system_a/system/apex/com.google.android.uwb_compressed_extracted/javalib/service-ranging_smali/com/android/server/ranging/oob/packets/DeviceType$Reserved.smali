.class public final Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;
.super Lcom/android/server/ranging/oob/packets/DeviceType;
.source "DeviceType.java"


# instance fields
.field private final value:S


# direct methods
.method private constructor <init>(S)V
    .registers 2

    .line 139
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/DeviceType;-><init>()V

    .line 140
    iput-short p1, p0, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;->value:S

    return-void
.end method

.method synthetic constructor <init>(SLcom/android/server/ranging/oob/packets/DeviceType-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;-><init>(S)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 159
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;

    const/4 v2, 0x0

    if-eqz v1, :cond_1e

    check-cast p1, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;

    .line 160
    iget-short p0, p0, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;->value:S

    .line 161
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    iget-short p1, p1, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;->value:S

    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p1

    .line 160
    invoke-static {p0, p1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result p0

    if-nez p0, :cond_1e

    return v0

    :cond_1e
    return v2
.end method

.method public hashCode()I
    .registers 1

    .line 167
    iget-short p0, p0, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;->value:S

    invoke-static {p0}, Ljava/lang/Short;->hashCode(S)I

    move-result p0

    return p0
.end method

.method public toShort()S
    .registers 1

    .line 145
    iget-short p0, p0, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;->value:S

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DeviceType.Reserved(0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short p0, p0, Lcom/android/server/ranging/oob/packets/DeviceType$Reserved;->value:S

    .line 152
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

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
