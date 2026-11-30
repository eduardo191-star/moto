.class final enum Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;
.super Ljava/lang/Enum;
.source "UwbMakeBeforeBreakEngine.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

.field public static final enum ALT_ONLY:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

.field public static final enum SWAPPING:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

.field public static final enum UWB_ONLY:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;


# direct methods
.method private static synthetic $values()[Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;
    .registers 3

    .line 80
    sget-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->UWB_ONLY:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    sget-object v1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->SWAPPING:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    sget-object v2, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->ALT_ONLY:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 81
    new-instance v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    const-string v1, "UWB_ONLY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->UWB_ONLY:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    .line 82
    new-instance v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    const-string v1, "SWAPPING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->SWAPPING:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    .line 83
    new-instance v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    const-string v1, "ALT_ONLY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->ALT_ONLY:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    .line 80
    invoke-static {}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->$values()[Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->$VALUES:[Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 80
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;
    .registers 2

    .line 80
    const-class v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    return-object p0
.end method

.method public static values()[Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;
    .registers 1

    .line 80
    sget-object v0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->$VALUES:[Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    invoke-virtual {v0}, [Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$State;

    return-object v0
.end method
