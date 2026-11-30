.class public abstract Lcom/android/server/ranging/oob/packets/WifiBandwidth;
.super Ljava/lang/Object;
.source "WifiBandwidth.java"


# static fields
.field public static final Mhz160:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz160;

.field public static final Mhz20:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz20;

.field public static final Mhz320:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz320;

.field public static final Mhz40:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz40;

.field public static final Mhz80:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz80;

.field public static final Mhz80Plus80:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz80Plus80;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 30
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz20;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz20;-><init>(Lcom/android/server/ranging/oob/packets/WifiBandwidth-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz20:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz20;

    .line 31
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz40;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz40;-><init>(Lcom/android/server/ranging/oob/packets/WifiBandwidth-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz40:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz40;

    .line 32
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz80;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz80;-><init>(Lcom/android/server/ranging/oob/packets/WifiBandwidth-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz80:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz80;

    .line 33
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz160;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz160;-><init>(Lcom/android/server/ranging/oob/packets/WifiBandwidth-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz160:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz160;

    .line 34
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz80Plus80;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz80Plus80;-><init>(Lcom/android/server/ranging/oob/packets/WifiBandwidth-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz80Plus80:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz80Plus80;

    .line 35
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz320;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz320;-><init>(Lcom/android/server/ranging/oob/packets/WifiBandwidth-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz320:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz320;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBandwidth;
    .registers 3

    .line 13
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_e

    .line 14
    sget-object p0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz20:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz20;

    return-object p0

    .line 15
    :cond_e
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_1c

    .line 16
    sget-object p0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz40:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz40;

    return-object p0

    .line 17
    :cond_1c
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_2a

    .line 18
    sget-object p0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz80:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz80;

    return-object p0

    .line 19
    :cond_2a
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x3

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_38

    .line 20
    sget-object p0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz160:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz160;

    return-object p0

    .line 21
    :cond_38
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_46

    .line 22
    sget-object p0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz80Plus80:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz80Plus80;

    return-object p0

    .line 23
    :cond_46
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x5

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_54

    .line 24
    sget-object p0, Lcom/android/server/ranging/oob/packets/WifiBandwidth;->Mhz320:Lcom/android/server/ranging/oob/packets/WifiBandwidth$Mhz320;

    return-object p0

    .line 26
    :cond_54
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Reserved;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/WifiBandwidth$Reserved;-><init>(BLcom/android/server/ranging/oob/packets/WifiBandwidth-IA;)V

    return-object v0
.end method


# virtual methods
.method public abstract toByte()B
.end method
