.class final enum Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;
.super Ljava/lang/Enum;
.source "BatteryService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/BatteryService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "BATTERY_INFO_ITEM"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

.field public static final enum BATTERY_INFO_CYCLE:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

.field public static final enum BATTERY_INFO_HEALTH:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

.field public static final enum BATTERY_INFO_PROTECION:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

.field public static final enum BATTERY_INFO_TURBO:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;


# direct methods
.method private static synthetic $values()[Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;
    .registers 4

    .line 327
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_PROTECION:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    sget-object v1, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_HEALTH:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    sget-object v2, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_CYCLE:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    sget-object v3, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_TURBO:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 328
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    const-string v1, "BATTERY_INFO_PROTECION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_PROTECION:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    .line 329
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    const-string v1, "BATTERY_INFO_HEALTH"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_HEALTH:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    .line 330
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    const-string v1, "BATTERY_INFO_CYCLE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_CYCLE:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    .line 331
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    const-string v1, "BATTERY_INFO_TURBO"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_TURBO:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    .line 327
    invoke-static {}, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->$values()[Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    move-result-object v0

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->$VALUES:[Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 327
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 327
    const-class v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    return-object v0
.end method

.method public static values()[Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;
    .registers 1

    .line 327
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->$VALUES:[Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    invoke-virtual {v0}, [Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    return-object v0
.end method
