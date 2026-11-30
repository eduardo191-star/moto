.class final enum Lcom/android/server/wifi/AfcLocation$LocationType;
.super Ljava/lang/Enum;
.source "AfcLocation.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/AfcLocation$LocationType;

.field public static final enum INDOOR:Lcom/android/server/wifi/AfcLocation$LocationType;

.field public static final enum LOCATION_TYPE_UNKNOWN:Lcom/android/server/wifi/AfcLocation$LocationType;

.field public static final enum OUTDOOR:Lcom/android/server/wifi/AfcLocation$LocationType;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/AfcLocation$LocationType;
    .registers 3

    .line 39
    sget-object v0, Lcom/android/server/wifi/AfcLocation$LocationType;->LOCATION_TYPE_UNKNOWN:Lcom/android/server/wifi/AfcLocation$LocationType;

    sget-object v1, Lcom/android/server/wifi/AfcLocation$LocationType;->INDOOR:Lcom/android/server/wifi/AfcLocation$LocationType;

    sget-object v2, Lcom/android/server/wifi/AfcLocation$LocationType;->OUTDOOR:Lcom/android/server/wifi/AfcLocation$LocationType;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/wifi/AfcLocation$LocationType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 40
    new-instance v0, Lcom/android/server/wifi/AfcLocation$LocationType;

    const-string v1, "LOCATION_TYPE_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/AfcLocation$LocationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/AfcLocation$LocationType;->LOCATION_TYPE_UNKNOWN:Lcom/android/server/wifi/AfcLocation$LocationType;

    .line 41
    new-instance v0, Lcom/android/server/wifi/AfcLocation$LocationType;

    const-string v1, "INDOOR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/AfcLocation$LocationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/AfcLocation$LocationType;->INDOOR:Lcom/android/server/wifi/AfcLocation$LocationType;

    .line 42
    new-instance v0, Lcom/android/server/wifi/AfcLocation$LocationType;

    const-string v1, "OUTDOOR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/AfcLocation$LocationType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/AfcLocation$LocationType;->OUTDOOR:Lcom/android/server/wifi/AfcLocation$LocationType;

    .line 39
    invoke-static {}, Lcom/android/server/wifi/AfcLocation$LocationType;->$values()[Lcom/android/server/wifi/AfcLocation$LocationType;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/AfcLocation$LocationType;->$VALUES:[Lcom/android/server/wifi/AfcLocation$LocationType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 39
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/AfcLocation$LocationType;
    .registers 2

    .line 39
    const-class v0, Lcom/android/server/wifi/AfcLocation$LocationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/AfcLocation$LocationType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/AfcLocation$LocationType;
    .registers 1

    .line 39
    sget-object v0, Lcom/android/server/wifi/AfcLocation$LocationType;->$VALUES:[Lcom/android/server/wifi/AfcLocation$LocationType;

    invoke-virtual {v0}, [Lcom/android/server/wifi/AfcLocation$LocationType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/AfcLocation$LocationType;

    return-object v0
.end method
