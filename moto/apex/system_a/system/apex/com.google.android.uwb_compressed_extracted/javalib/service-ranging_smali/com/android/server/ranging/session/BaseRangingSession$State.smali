.class final enum Lcom/android/server/ranging/session/BaseRangingSession$State;
.super Ljava/lang/Enum;
.source "BaseRangingSession.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/ranging/session/BaseRangingSession$State;

.field public static final enum STARTED:Lcom/android/server/ranging/session/BaseRangingSession$State;

.field public static final enum STARTING:Lcom/android/server/ranging/session/BaseRangingSession$State;

.field public static final enum STOPPED:Lcom/android/server/ranging/session/BaseRangingSession$State;

.field public static final enum STOPPING:Lcom/android/server/ranging/session/BaseRangingSession$State;


# direct methods
.method private static synthetic $values()[Lcom/android/server/ranging/session/BaseRangingSession$State;
    .registers 4

    .line 442
    sget-object v0, Lcom/android/server/ranging/session/BaseRangingSession$State;->STARTING:Lcom/android/server/ranging/session/BaseRangingSession$State;

    sget-object v1, Lcom/android/server/ranging/session/BaseRangingSession$State;->STARTED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    sget-object v2, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPING:Lcom/android/server/ranging/session/BaseRangingSession$State;

    sget-object v3, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/ranging/session/BaseRangingSession$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 443
    new-instance v0, Lcom/android/server/ranging/session/BaseRangingSession$State;

    const-string v1, "STARTING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/session/BaseRangingSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/session/BaseRangingSession$State;->STARTING:Lcom/android/server/ranging/session/BaseRangingSession$State;

    .line 444
    new-instance v0, Lcom/android/server/ranging/session/BaseRangingSession$State;

    const-string v1, "STARTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/session/BaseRangingSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/session/BaseRangingSession$State;->STARTED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    .line 445
    new-instance v0, Lcom/android/server/ranging/session/BaseRangingSession$State;

    const-string v1, "STOPPING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/session/BaseRangingSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPING:Lcom/android/server/ranging/session/BaseRangingSession$State;

    .line 446
    new-instance v0, Lcom/android/server/ranging/session/BaseRangingSession$State;

    const-string v1, "STOPPED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/session/BaseRangingSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    .line 442
    invoke-static {}, Lcom/android/server/ranging/session/BaseRangingSession$State;->$values()[Lcom/android/server/ranging/session/BaseRangingSession$State;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/session/BaseRangingSession$State;->$VALUES:[Lcom/android/server/ranging/session/BaseRangingSession$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 442
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/ranging/session/BaseRangingSession$State;
    .registers 2

    .line 442
    const-class v0, Lcom/android/server/ranging/session/BaseRangingSession$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/session/BaseRangingSession$State;

    return-object p0
.end method

.method public static values()[Lcom/android/server/ranging/session/BaseRangingSession$State;
    .registers 1

    .line 442
    sget-object v0, Lcom/android/server/ranging/session/BaseRangingSession$State;->$VALUES:[Lcom/android/server/ranging/session/BaseRangingSession$State;

    invoke-virtual {v0}, [Lcom/android/server/ranging/session/BaseRangingSession$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/ranging/session/BaseRangingSession$State;

    return-object v0
.end method
