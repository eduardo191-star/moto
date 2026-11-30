.class public abstract Lcom/android/server/ranging/oob/packets/WifiBand;
.super Ljava/lang/Object;
.source "WifiBand.java"


# static fields
.field public static final Ghz2:Lcom/android/server/ranging/oob/packets/WifiBand$Ghz2;

.field public static final Ghz5:Lcom/android/server/ranging/oob/packets/WifiBand$Ghz5;

.field public static final Ghz6:Lcom/android/server/ranging/oob/packets/WifiBand$Ghz6;

.field public static final Undefined:Lcom/android/server/ranging/oob/packets/WifiBand$Undefined;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 24
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBand$Undefined;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBand$Undefined;-><init>(Lcom/android/server/ranging/oob/packets/WifiBand-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/WifiBand;->Undefined:Lcom/android/server/ranging/oob/packets/WifiBand$Undefined;

    .line 25
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBand$Ghz2;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBand$Ghz2;-><init>(Lcom/android/server/ranging/oob/packets/WifiBand-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/WifiBand;->Ghz2:Lcom/android/server/ranging/oob/packets/WifiBand$Ghz2;

    .line 26
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBand$Ghz5;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBand$Ghz5;-><init>(Lcom/android/server/ranging/oob/packets/WifiBand-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/WifiBand;->Ghz5:Lcom/android/server/ranging/oob/packets/WifiBand$Ghz5;

    .line 27
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiBand$Ghz6;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiBand$Ghz6;-><init>(Lcom/android/server/ranging/oob/packets/WifiBand-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/WifiBand;->Ghz6:Lcom/android/server/ranging/oob/packets/WifiBand$Ghz6;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromByte(B)Lcom/android/server/ranging/oob/packets/WifiBand;
    .registers 3

    .line 7
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_e

    .line 8
    sget-object p0, Lcom/android/server/ranging/oob/packets/WifiBand;->Undefined:Lcom/android/server/ranging/oob/packets/WifiBand$Undefined;

    return-object p0

    .line 9
    :cond_e
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_1c

    .line 10
    sget-object p0, Lcom/android/server/ranging/oob/packets/WifiBand;->Ghz2:Lcom/android/server/ranging/oob/packets/WifiBand$Ghz2;

    return-object p0

    .line 11
    :cond_1c
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_2a

    .line 12
    sget-object p0, Lcom/android/server/ranging/oob/packets/WifiBand;->Ghz5:Lcom/android/server/ranging/oob/packets/WifiBand$Ghz5;

    return-object p0

    .line 13
    :cond_2a
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_38

    .line 14
    sget-object p0, Lcom/android/server/ranging/oob/packets/WifiBand;->Ghz6:Lcom/android/server/ranging/oob/packets/WifiBand$Ghz6;

    return-object p0

    .line 19
    :cond_38
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, " is invalid for closed enum WifiBand"

    const-string v1, "Value 0x"

    invoke-static {v1, p0, v0}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public abstract toByte()B
.end method
