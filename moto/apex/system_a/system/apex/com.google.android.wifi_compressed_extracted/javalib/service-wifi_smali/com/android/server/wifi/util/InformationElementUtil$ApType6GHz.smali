.class public final enum Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;
.super Ljava/lang/Enum;
.source "InformationElementUtil.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

.field public static final enum AP_TYPE_6GHZ_INDOOR:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

.field public static final enum AP_TYPE_6GHZ_STANDARD_POWER:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

.field public static final enum AP_TYPE_6GHZ_UNKNOWN:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;
    .registers 3

    .line 58
    sget-object v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->AP_TYPE_6GHZ_UNKNOWN:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    sget-object v1, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->AP_TYPE_6GHZ_INDOOR:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    sget-object v2, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->AP_TYPE_6GHZ_STANDARD_POWER:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 59
    new-instance v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    const-string v1, "AP_TYPE_6GHZ_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->AP_TYPE_6GHZ_UNKNOWN:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    .line 60
    new-instance v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    const-string v1, "AP_TYPE_6GHZ_INDOOR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->AP_TYPE_6GHZ_INDOOR:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    .line 61
    new-instance v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    const-string v1, "AP_TYPE_6GHZ_STANDARD_POWER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->AP_TYPE_6GHZ_STANDARD_POWER:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    .line 58
    invoke-static {}, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->$values()[Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->$VALUES:[Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;
    .registers 2

    .line 58
    const-class v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;
    .registers 1

    .line 58
    sget-object v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->$VALUES:[Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    invoke-virtual {v0}, [Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    return-object v0
.end method
