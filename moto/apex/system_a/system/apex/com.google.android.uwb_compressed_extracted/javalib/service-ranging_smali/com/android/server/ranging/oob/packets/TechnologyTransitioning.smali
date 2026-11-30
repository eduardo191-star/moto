.class public abstract Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;
.super Ljava/lang/Object;
.source "TechnologyTransitioning.java"


# static fields
.field public static final MakeBeforeBreak:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$MakeBeforeBreak;

.field public static final NotSupported:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$NotSupported;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 18
    new-instance v0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$NotSupported;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$NotSupported;-><init>(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;->NotSupported:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$NotSupported;

    .line 19
    new-instance v0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$MakeBeforeBreak;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$MakeBeforeBreak;-><init>(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;->MakeBeforeBreak:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$MakeBeforeBreak;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromByte(B)Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;
    .registers 3

    .line 9
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_e

    .line 10
    sget-object p0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;->NotSupported:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$NotSupported;

    return-object p0

    .line 11
    :cond_e
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_1c

    .line 12
    sget-object p0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;->MakeBeforeBreak:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$MakeBeforeBreak;

    return-object p0

    .line 14
    :cond_1c
    new-instance v0, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;-><init>(BLcom/android/server/ranging/oob/packets/TechnologyTransitioning-IA;)V

    return-object v0
.end method


# virtual methods
.method public abstract toByte()B
.end method
