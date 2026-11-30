.class final enum Lcom/android/server/wifi/usd/UsdRequestManager$Role;
.super Ljava/lang/Enum;
.source "UsdRequestManager.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/usd/UsdRequestManager$Role;

.field public static final enum NONE:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

.field public static final enum PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

.field public static final enum SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/usd/UsdRequestManager$Role;
    .registers 3

    .line 101
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->NONE:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    sget-object v1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    sget-object v2, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 102
    new-instance v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/usd/UsdRequestManager$Role;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->NONE:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    new-instance v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    const-string v1, "PUBLISHER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/usd/UsdRequestManager$Role;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    new-instance v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    const-string v1, "SUBSCRIBER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/usd/UsdRequestManager$Role;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    .line 101
    invoke-static {}, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->$values()[Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->$VALUES:[Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 101
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/usd/UsdRequestManager$Role;
    .registers 2

    .line 101
    const-class v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/usd/UsdRequestManager$Role;
    .registers 1

    .line 101
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->$VALUES:[Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-virtual {v0}, [Lcom/android/server/wifi/usd/UsdRequestManager$Role;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    return-object v0
.end method
