.class public abstract Lcom/android/server/ranging/oob/packets/Technology;
.super Ljava/lang/Object;
.source "Technology.java"


# static fields
.field public static final BleCs:Lcom/android/server/ranging/oob/packets/Technology$BleCs;

.field public static final BleRssi:Lcom/android/server/ranging/oob/packets/Technology$BleRssi;

.field public static final Uwb:Lcom/android/server/ranging/oob/packets/Technology$Uwb;

.field public static final WifiNanRtt:Lcom/android/server/ranging/oob/packets/Technology$WifiNanRtt;

.field public static final WifiPd:Lcom/android/server/ranging/oob/packets/Technology$WifiPd;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 27
    new-instance v0, Lcom/android/server/ranging/oob/packets/Technology$Uwb;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/Technology$Uwb;-><init>(Lcom/android/server/ranging/oob/packets/Technology-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/Technology;->Uwb:Lcom/android/server/ranging/oob/packets/Technology$Uwb;

    .line 28
    new-instance v0, Lcom/android/server/ranging/oob/packets/Technology$BleCs;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/Technology$BleCs;-><init>(Lcom/android/server/ranging/oob/packets/Technology-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/Technology;->BleCs:Lcom/android/server/ranging/oob/packets/Technology$BleCs;

    .line 29
    new-instance v0, Lcom/android/server/ranging/oob/packets/Technology$WifiNanRtt;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/Technology$WifiNanRtt;-><init>(Lcom/android/server/ranging/oob/packets/Technology-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/Technology;->WifiNanRtt:Lcom/android/server/ranging/oob/packets/Technology$WifiNanRtt;

    .line 30
    new-instance v0, Lcom/android/server/ranging/oob/packets/Technology$BleRssi;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/Technology$BleRssi;-><init>(Lcom/android/server/ranging/oob/packets/Technology-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/Technology;->BleRssi:Lcom/android/server/ranging/oob/packets/Technology$BleRssi;

    .line 31
    new-instance v0, Lcom/android/server/ranging/oob/packets/Technology$WifiPd;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/Technology$WifiPd;-><init>(Lcom/android/server/ranging/oob/packets/Technology-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/Technology;->WifiPd:Lcom/android/server/ranging/oob/packets/Technology$WifiPd;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Reserved(B)Lcom/android/server/ranging/oob/packets/Technology$Reserved;
    .registers 5

    .line 34
    invoke-static {p0}, Lcom/android/server/ranging/oob/packets/Technology;->fromByte(B)Lcom/android/server/ranging/oob/packets/Technology;

    move-result-object v0

    .line 35
    instance-of v1, v0, Lcom/android/server/ranging/oob/packets/Technology$Reserved;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/android/server/ranging/oob/packets/Technology$Reserved;

    return-object v0

    .line 36
    :cond_b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 39
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    .line 36
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Value 0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 39
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is invalid for the fallback tag because it matches named tag "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static fromByte(B)Lcom/android/server/ranging/oob/packets/Technology;
    .registers 3

    .line 12
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_e

    .line 13
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->Uwb:Lcom/android/server/ranging/oob/packets/Technology$Uwb;

    return-object p0

    .line 14
    :cond_e
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_1c

    .line 15
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->BleCs:Lcom/android/server/ranging/oob/packets/Technology$BleCs;

    return-object p0

    .line 16
    :cond_1c
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_2a

    .line 17
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->WifiNanRtt:Lcom/android/server/ranging/oob/packets/Technology$WifiNanRtt;

    return-object p0

    .line 18
    :cond_2a
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x3

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_38

    .line 19
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->BleRssi:Lcom/android/server/ranging/oob/packets/Technology$BleRssi;

    return-object p0

    .line 20
    :cond_38
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x5

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_46

    .line 21
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->WifiPd:Lcom/android/server/ranging/oob/packets/Technology$WifiPd;

    return-object p0

    .line 23
    :cond_46
    new-instance v0, Lcom/android/server/ranging/oob/packets/Technology$Reserved;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/Technology$Reserved;-><init>(BLcom/android/server/ranging/oob/packets/Technology-IA;)V

    return-object v0
.end method


# virtual methods
.method public abstract toByte()B
.end method
