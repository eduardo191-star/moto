.class final enum Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;
.super Ljava/lang/Enum;
.source "Nat464Xlat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

.field public static final enum DISCOVERING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

.field public static final enum IDLE:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

.field public static final enum RUNNING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

.field public static final enum STARTING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;
    .registers 4

    .line 86
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->IDLE:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->DISCOVERING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->STARTING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->RUNNING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    filled-new-array {v0, v1, v2, v3}, [Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 87
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->IDLE:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    .line 88
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    const-string v1, "DISCOVERING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->DISCOVERING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    .line 89
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    const-string v1, "STARTING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->STARTING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    .line 90
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    const-string v1, "RUNNING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->RUNNING:Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    .line 86
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->$values()[Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->$VALUES:[Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 86
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;
    .registers 2

    .line 86
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;
    .registers 1

    .line 86
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->$VALUES:[Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/android/server/connectivity/Nat464Xlat$State;

    return-object v0
.end method
