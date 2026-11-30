.class public final enum Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;
.super Ljava/lang/Enum;
.source "RttRangingDevice.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

.field public static final enum PUBLISHER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

.field public static final enum STATION:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

.field public static final enum SUBSCRIBER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;


# direct methods
.method private static synthetic $values()[Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;
    .registers 3

    .line 532
    sget-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->PUBLISHER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    sget-object v1, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->SUBSCRIBER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    sget-object v2, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->STATION:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    filled-new-array {v0, v1, v2}, [Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 533
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    const-string v1, "PUBLISHER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->PUBLISHER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    .line 534
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    const-string v1, "SUBSCRIBER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->SUBSCRIBER:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    .line 535
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    const-string v1, "STATION"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->STATION:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    .line 532
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->$values()[Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    move-result-object v0

    sput-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->$VALUES:[Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 532
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;
    .registers 2

    .line 532
    const-class v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    return-object p0
.end method

.method public static values()[Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;
    .registers 1

    .line 532
    sget-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->$VALUES:[Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    invoke-virtual {v0}, [Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    return-object v0
.end method
