.class public abstract Lcom/android/server/ranging/oob/packets/PreambleType;
.super Ljava/lang/Object;
.source "PreambleType.java"


# static fields
.field public static final Legacy:Lcom/android/server/ranging/oob/packets/PreambleType$Legacy;

.field public static final PreambleEht:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleEht;

.field public static final PreambleHe:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleHe;

.field public static final PreambleHt:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleHt;

.field public static final PreambleVht:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleVht;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 27
    new-instance v0, Lcom/android/server/ranging/oob/packets/PreambleType$Legacy;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/PreambleType$Legacy;-><init>(Lcom/android/server/ranging/oob/packets/PreambleType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/PreambleType;->Legacy:Lcom/android/server/ranging/oob/packets/PreambleType$Legacy;

    .line 28
    new-instance v0, Lcom/android/server/ranging/oob/packets/PreambleType$PreambleHt;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/PreambleType$PreambleHt;-><init>(Lcom/android/server/ranging/oob/packets/PreambleType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/PreambleType;->PreambleHt:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleHt;

    .line 29
    new-instance v0, Lcom/android/server/ranging/oob/packets/PreambleType$PreambleVht;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/PreambleType$PreambleVht;-><init>(Lcom/android/server/ranging/oob/packets/PreambleType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/PreambleType;->PreambleVht:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleVht;

    .line 30
    new-instance v0, Lcom/android/server/ranging/oob/packets/PreambleType$PreambleHe;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/PreambleType$PreambleHe;-><init>(Lcom/android/server/ranging/oob/packets/PreambleType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/PreambleType;->PreambleHe:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleHe;

    .line 31
    new-instance v0, Lcom/android/server/ranging/oob/packets/PreambleType$PreambleEht;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/PreambleType$PreambleEht;-><init>(Lcom/android/server/ranging/oob/packets/PreambleType-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/PreambleType;->PreambleEht:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleEht;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromByte(B)Lcom/android/server/ranging/oob/packets/PreambleType;
    .registers 3

    .line 12
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_e

    .line 13
    sget-object p0, Lcom/android/server/ranging/oob/packets/PreambleType;->Legacy:Lcom/android/server/ranging/oob/packets/PreambleType$Legacy;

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
    sget-object p0, Lcom/android/server/ranging/oob/packets/PreambleType;->PreambleHt:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleHt;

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
    sget-object p0, Lcom/android/server/ranging/oob/packets/PreambleType;->PreambleVht:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleVht;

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
    sget-object p0, Lcom/android/server/ranging/oob/packets/PreambleType;->PreambleHe:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleHe;

    return-object p0

    .line 20
    :cond_38
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_46

    .line 21
    sget-object p0, Lcom/android/server/ranging/oob/packets/PreambleType;->PreambleEht:Lcom/android/server/ranging/oob/packets/PreambleType$PreambleEht;

    return-object p0

    .line 23
    :cond_46
    new-instance v0, Lcom/android/server/ranging/oob/packets/PreambleType$Reserved;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/PreambleType$Reserved;-><init>(BLcom/android/server/ranging/oob/packets/PreambleType-IA;)V

    return-object v0
.end method


# virtual methods
.method public abstract toByte()B
.end method
