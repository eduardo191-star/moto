.class final enum Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;
.super Ljava/lang/Enum;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "UnneededFor"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

.field public static final enum LINGER:Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

.field public static final enum TEARDOWN:Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;
    .registers 2

    .line 683
    sget-object v0, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;->LINGER:Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    sget-object v1, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;->TEARDOWN:Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    filled-new-array {v0, v1}, [Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 684
    new-instance v0, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    const-string v1, "LINGER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;->LINGER:Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    .line 685
    new-instance v0, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    const-string v1, "TEARDOWN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;->TEARDOWN:Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    .line 683
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;->$values()[Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;->$VALUES:[Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 683
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;
    .registers 2

    .line 683
    const-class v0, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;
    .registers 1

    .line 683
    sget-object v0, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;->$VALUES:[Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    return-object v0
.end method
