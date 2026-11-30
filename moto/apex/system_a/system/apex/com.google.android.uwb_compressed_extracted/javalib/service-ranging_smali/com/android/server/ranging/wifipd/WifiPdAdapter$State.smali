.class public final enum Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;
.super Ljava/lang/Enum;
.source "WifiPdAdapter.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

.field public static final enum STARTED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

.field public static final enum STOPPED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;


# direct methods
.method private static synthetic $values()[Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;
    .registers 2

    .line 249
    sget-object v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STARTED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    sget-object v1, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STOPPED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    filled-new-array {v0, v1}, [Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 250
    new-instance v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    const-string v1, "STARTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STARTED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    .line 251
    new-instance v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    const-string v1, "STOPPED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STOPPED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    .line 249
    invoke-static {}, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->$values()[Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->$VALUES:[Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 249
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;
    .registers 2

    .line 249
    const-class v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    return-object p0
.end method

.method public static values()[Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;
    .registers 1

    .line 249
    sget-object v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->$VALUES:[Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    invoke-virtual {v0}, [Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    return-object v0
.end method
