.class public final enum Lcom/android/server/ranging/RangingTechnology;
.super Ljava/lang/Enum;
.source "RangingTechnology.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/ranging/RangingTechnology;

.field public static final enum CS:Lcom/android/server/ranging/RangingTechnology;

.field public static final enum RSSI:Lcom/android/server/ranging/RangingTechnology;

.field public static final enum RTT:Lcom/android/server/ranging/RangingTechnology;

.field public static final enum RTT_STATION:Lcom/android/server/ranging/RangingTechnology;

.field public static final TECHNOLOGIES:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

.field public static final enum UWB:Lcom/android/server/ranging/RangingTechnology;

.field public static final enum WIFI_PD:Lcom/android/server/ranging/RangingTechnology;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/ranging/RangingTechnology;
    .registers 6

    .line 39
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    sget-object v1, Lcom/android/server/ranging/RangingTechnology;->CS:Lcom/android/server/ranging/RangingTechnology;

    sget-object v2, Lcom/android/server/ranging/RangingTechnology;->RTT:Lcom/android/server/ranging/RangingTechnology;

    sget-object v3, Lcom/android/server/ranging/RangingTechnology;->RSSI:Lcom/android/server/ranging/RangingTechnology;

    sget-object v4, Lcom/android/server/ranging/RangingTechnology;->RTT_STATION:Lcom/android/server/ranging/RangingTechnology;

    sget-object v5, Lcom/android/server/ranging/RangingTechnology;->WIFI_PD:Lcom/android/server/ranging/RangingTechnology;

    filled-new-array/range {v0 .. v5}, [Lcom/android/server/ranging/RangingTechnology;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 40
    new-instance v0, Lcom/android/server/ranging/RangingTechnology;

    const-string v1, "UWB"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/ranging/RangingTechnology;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    .line 41
    new-instance v0, Lcom/android/server/ranging/RangingTechnology;

    const-string v1, "CS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/ranging/RangingTechnology;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingTechnology;->CS:Lcom/android/server/ranging/RangingTechnology;

    .line 43
    new-instance v0, Lcom/android/server/ranging/RangingTechnology;

    const-string v1, "RTT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/ranging/RangingTechnology;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingTechnology;->RTT:Lcom/android/server/ranging/RangingTechnology;

    .line 44
    new-instance v0, Lcom/android/server/ranging/RangingTechnology;

    const-string v1, "RSSI"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/ranging/RangingTechnology;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingTechnology;->RSSI:Lcom/android/server/ranging/RangingTechnology;

    .line 45
    new-instance v0, Lcom/android/server/ranging/RangingTechnology;

    const-string v1, "RTT_STATION"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/ranging/RangingTechnology;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingTechnology;->RTT_STATION:Lcom/android/server/ranging/RangingTechnology;

    .line 46
    new-instance v0, Lcom/android/server/ranging/RangingTechnology;

    const-string v1, "WIFI_PD"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/ranging/RangingTechnology;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/ranging/RangingTechnology;->WIFI_PD:Lcom/android/server/ranging/RangingTechnology;

    .line 39
    invoke-static {}, Lcom/android/server/ranging/RangingTechnology;->$values()[Lcom/android/server/ranging/RangingTechnology;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/RangingTechnology;->$VALUES:[Lcom/android/server/ranging/RangingTechnology;

    .line 49
    invoke-static {}, Lcom/android/server/ranging/RangingTechnology;->values()[Lcom/android/server/ranging/RangingTechnology;

    move-result-object v0

    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->copyOf([Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/RangingTechnology;->TECHNOLOGIES:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 55
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 56
    iput p3, p0, Lcom/android/server/ranging/RangingTechnology;->value:I

    return-void
.end method

.method public static fromByte(B)Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 68
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Lcom/android/server/ranging/RangingTechnology;->fromValue(I)Lcom/android/server/ranging/RangingTechnology;

    move-result-object p0

    return-object p0
.end method

.method public static fromName(Ljava/lang/String;)Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 154
    invoke-static {p0}, Lcom/android/server/ranging/RangingTechnology;->valueOf(Ljava/lang/String;)Lcom/android/server/ranging/RangingTechnology;

    move-result-object p0

    return-object p0
.end method

.method public static fromValue(I)Lcom/android/server/ranging/RangingTechnology;
    .registers 2

    .line 61
    :try_start_0
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->TECHNOLOGIES:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/RangingTechnology;
    :try_end_8
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/ranging/RangingTechnology;
    .registers 2

    .line 39
    const-class v0, Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/RangingTechnology;

    return-object p0
.end method

.method public static values()[Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 39
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->$VALUES:[Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0}, [Lcom/android/server/ranging/RangingTechnology;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/ranging/RangingTechnology;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 1

    .line 72
    iget p0, p0, Lcom/android/server/ranging/RangingTechnology;->value:I

    return p0
.end method

.method public isSupported(Landroid/content/Context;)Z
    .registers 3

    .line 84
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_30

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2b

    const/4 v0, 0x2

    if-eq p0, v0, :cond_26

    const/4 v0, 0x3

    if-eq p0, v0, :cond_21

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1c

    const/4 v0, 0x5

    if-eq p0, v0, :cond_17

    const/4 p0, 0x0

    return p0

    .line 96
    :cond_17
    invoke-static {p1}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 94
    :cond_1c
    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 92
    :cond_21
    invoke-static {p1}, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 90
    :cond_26
    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 88
    :cond_2b
    invoke-static {p1}, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 86
    :cond_30
    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public toByte()B
    .registers 1

    .line 76
    iget p0, p0, Lcom/android/server/ranging/RangingTechnology;->value:I

    int-to-byte p0, p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 149
    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
