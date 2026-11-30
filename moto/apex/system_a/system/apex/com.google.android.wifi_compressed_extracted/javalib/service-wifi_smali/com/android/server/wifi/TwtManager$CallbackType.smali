.class final enum Lcom/android/server/wifi/TwtManager$CallbackType;
.super Ljava/lang/Enum;
.source "TwtManager.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/TwtManager$CallbackType;

.field public static final enum SETUP:Lcom/android/server/wifi/TwtManager$CallbackType;

.field public static final enum STATS:Lcom/android/server/wifi/TwtManager$CallbackType;

.field public static final enum TEARDOWN:Lcom/android/server/wifi/TwtManager$CallbackType;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/TwtManager$CallbackType;
    .registers 3

    .line 89
    sget-object v0, Lcom/android/server/wifi/TwtManager$CallbackType;->SETUP:Lcom/android/server/wifi/TwtManager$CallbackType;

    sget-object v1, Lcom/android/server/wifi/TwtManager$CallbackType;->STATS:Lcom/android/server/wifi/TwtManager$CallbackType;

    sget-object v2, Lcom/android/server/wifi/TwtManager$CallbackType;->TEARDOWN:Lcom/android/server/wifi/TwtManager$CallbackType;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/wifi/TwtManager$CallbackType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 89
    new-instance v0, Lcom/android/server/wifi/TwtManager$CallbackType;

    const-string v1, "SETUP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/TwtManager$CallbackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/TwtManager$CallbackType;->SETUP:Lcom/android/server/wifi/TwtManager$CallbackType;

    new-instance v0, Lcom/android/server/wifi/TwtManager$CallbackType;

    const-string v1, "STATS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/TwtManager$CallbackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/TwtManager$CallbackType;->STATS:Lcom/android/server/wifi/TwtManager$CallbackType;

    new-instance v0, Lcom/android/server/wifi/TwtManager$CallbackType;

    const-string v1, "TEARDOWN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/TwtManager$CallbackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/TwtManager$CallbackType;->TEARDOWN:Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-static {}, Lcom/android/server/wifi/TwtManager$CallbackType;->$values()[Lcom/android/server/wifi/TwtManager$CallbackType;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/TwtManager$CallbackType;->$VALUES:[Lcom/android/server/wifi/TwtManager$CallbackType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 89
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/TwtManager$CallbackType;
    .registers 2

    .line 89
    const-class v0, Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/TwtManager$CallbackType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/TwtManager$CallbackType;
    .registers 1

    .line 89
    sget-object v0, Lcom/android/server/wifi/TwtManager$CallbackType;->$VALUES:[Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-virtual {v0}, [Lcom/android/server/wifi/TwtManager$CallbackType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/TwtManager$CallbackType;

    return-object v0
.end method
