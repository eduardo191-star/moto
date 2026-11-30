.class final enum Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;
.super Ljava/lang/Enum;
.source "RangingServiceManager.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

.field public static final enum ACTIVE:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

.field public static final enum CLOSED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

.field public static final enum CONFIGURED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;


# direct methods
.method private static synthetic $values()[Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;
    .registers 3

    .line 401
    sget-object v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->CLOSED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    sget-object v1, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->CONFIGURED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    sget-object v2, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->ACTIVE:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 402
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    const-string v1, "CLOSED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->CLOSED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    .line 403
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    const-string v1, "CONFIGURED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->CONFIGURED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    .line 404
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    const-string v1, "ACTIVE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->ACTIVE:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    .line 401
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->$values()[Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->$VALUES:[Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 401
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;
    .registers 2

    .line 401
    const-class v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    return-object p0
.end method

.method public static values()[Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;
    .registers 1

    .line 401
    sget-object v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->$VALUES:[Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    invoke-virtual {v0}, [Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    return-object v0
.end method
