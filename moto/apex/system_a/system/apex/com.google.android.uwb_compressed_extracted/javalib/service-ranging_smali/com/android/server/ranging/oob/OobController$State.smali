.class final enum Lcom/android/server/ranging/oob/OobController$State;
.super Ljava/lang/Enum;
.source "OobController.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/ranging/oob/OobController$State;

.field public static final enum CLOSED:Lcom/android/server/ranging/oob/OobController$State;

.field public static final enum CONNECTED:Lcom/android/server/ranging/oob/OobController$State;

.field public static final enum DISCONNECTED:Lcom/android/server/ranging/oob/OobController$State;


# direct methods
.method private static synthetic $values()[Lcom/android/server/ranging/oob/OobController$State;
    .registers 3

    .line 291
    sget-object v0, Lcom/android/server/ranging/oob/OobController$State;->CONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    sget-object v1, Lcom/android/server/ranging/oob/OobController$State;->DISCONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    sget-object v2, Lcom/android/server/ranging/oob/OobController$State;->CLOSED:Lcom/android/server/ranging/oob/OobController$State;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/ranging/oob/OobController$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 292
    new-instance v0, Lcom/android/server/ranging/oob/OobController$State;

    const-string v1, "CONNECTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/oob/OobController$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/oob/OobController$State;->CONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    .line 293
    new-instance v0, Lcom/android/server/ranging/oob/OobController$State;

    const-string v1, "DISCONNECTED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/oob/OobController$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/oob/OobController$State;->DISCONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    .line 294
    new-instance v0, Lcom/android/server/ranging/oob/OobController$State;

    const-string v1, "CLOSED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/oob/OobController$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/oob/OobController$State;->CLOSED:Lcom/android/server/ranging/oob/OobController$State;

    .line 291
    invoke-static {}, Lcom/android/server/ranging/oob/OobController$State;->$values()[Lcom/android/server/ranging/oob/OobController$State;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/oob/OobController$State;->$VALUES:[Lcom/android/server/ranging/oob/OobController$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 291
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/ranging/oob/OobController$State;
    .registers 2

    .line 291
    const-class v0, Lcom/android/server/ranging/oob/OobController$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/oob/OobController$State;

    return-object p0
.end method

.method public static values()[Lcom/android/server/ranging/oob/OobController$State;
    .registers 1

    .line 291
    sget-object v0, Lcom/android/server/ranging/oob/OobController$State;->$VALUES:[Lcom/android/server/ranging/oob/OobController$State;

    invoke-virtual {v0}, [Lcom/android/server/ranging/oob/OobController$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/ranging/oob/OobController$State;

    return-object v0
.end method
