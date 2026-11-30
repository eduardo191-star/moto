.class public abstract Lcom/android/server/ranging/oob/packets/UwbDeviceRole;
.super Ljava/lang/Object;
.source "UwbDeviceRole.java"


# static fields
.field public static final Initiator:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;

.field public static final Responder:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Responder;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 20
    new-instance v0, Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;-><init>(Lcom/android/server/ranging/oob/packets/UwbDeviceRole-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Initiator:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;

    .line 21
    new-instance v0, Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Responder;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Responder;-><init>(Lcom/android/server/ranging/oob/packets/UwbDeviceRole-IA;)V

    sput-object v0, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Responder:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Responder;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromByte(B)Lcom/android/server/ranging/oob/packets/UwbDeviceRole;
    .registers 3

    .line 7
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_e

    .line 8
    sget-object p0, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Initiator:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Initiator;

    return-object p0

    .line 9
    :cond_e
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v0

    if-nez v0, :cond_1c

    .line 10
    sget-object p0, Lcom/android/server/ranging/oob/packets/UwbDeviceRole;->Responder:Lcom/android/server/ranging/oob/packets/UwbDeviceRole$Responder;

    return-object p0

    .line 15
    :cond_1c
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, " is invalid for closed enum UwbDeviceRole"

    const-string v1, "Value 0x"

    invoke-static {v1, p0, v0}, Lcom/android/server/ranging/oob/packets/Motion$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public abstract toByte()B
.end method
