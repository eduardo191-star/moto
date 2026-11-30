.class public final enum Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;
.super Ljava/lang/Enum;
.source "UwbSessionManager.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

.field public static final enum ACTIVE:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

.field public static final enum CLOSING:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

.field public static final enum STOPPED:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

.field public static final enum STOPPING:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;
    .registers 4

    .line 3566
    sget-object v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->ACTIVE:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    sget-object v1, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->STOPPING:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    sget-object v2, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->STOPPED:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    sget-object v3, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->CLOSING:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 3567
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    const-string v1, "ACTIVE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->ACTIVE:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    .line 3568
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    const-string v1, "STOPPING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->STOPPING:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    .line 3569
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    const-string v1, "STOPPED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->STOPPED:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    .line 3570
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    const-string v1, "CLOSING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->CLOSING:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    .line 3566
    invoke-static {}, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->$values()[Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->$VALUES:[Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 3566
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;
    .registers 2

    .line 3566
    const-class v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;
    .registers 1

    .line 3566
    sget-object v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->$VALUES:[Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-virtual {v0}, [Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    return-object v0
.end method
