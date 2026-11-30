.class public abstract Lcom/android/server/ranging/oob/packets/Version;
.super Ljava/lang/Object;
.source "Version.java"


# static fields
.field public static final Current:Lcom/android/server/ranging/oob/packets/Version$Current;

.field public static final V1:Lcom/android/server/ranging/oob/packets/Version$V1;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 15
    new-instance v0, Lcom/android/server/ranging/oob/packets/Version$V1;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/Version$V1;-><init>(Lcom/android/server/ranging/oob/packets/Version-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/Version;->V1:Lcom/android/server/ranging/oob/packets/Version$V1;

    .line 16
    new-instance v0, Lcom/android/server/ranging/oob/packets/Version$Current;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/Version$Current;-><init>(Lcom/android/server/ranging/oob/packets/Version-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/Version;->Current:Lcom/android/server/ranging/oob/packets/Version$Current;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromByte(B)Lcom/android/server/ranging/oob/packets/Version;
    .registers 3

    .line 6
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_e

    .line 7
    sget-object p0, Lcom/android/server/ranging/oob/packets/Version;->V1:Lcom/android/server/ranging/oob/packets/Version$V1;

    return-object p0

    .line 8
    :cond_e
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_1c

    .line 9
    sget-object p0, Lcom/android/server/ranging/oob/packets/Version;->Current:Lcom/android/server/ranging/oob/packets/Version$Current;

    return-object p0

    .line 11
    :cond_1c
    new-instance v0, Lcom/android/server/ranging/oob/packets/Version$Future;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/Version$Future;-><init>(BLcom/android/server/ranging/oob/packets/Version-IA;)V

    return-object v0
.end method


# virtual methods
.method public abstract toByte()B
.end method
