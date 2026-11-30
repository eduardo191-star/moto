.class final enum Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;
.super Ljava/lang/Enum;
.source "BatteryService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/BatteryService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "BATTERY_TEMP_ZONE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

.field public static final enum HIGH_SHUTDOWN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

.field public static final enum HIGH_SHUTDOWN_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

.field public static final enum HIGH_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

.field public static final enum LOW_SHUTDOWN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

.field public static final enum LOW_SHUTDOWN_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

.field public static final enum LOW_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

.field public static final enum NORMAL_CHARGE:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;


# direct methods
.method private static synthetic $values()[Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;
    .registers 7

    .line 2117
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_SHUTDOWN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v1, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_SHUTDOWN_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v2, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v3, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->NORMAL_CHARGE:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v4, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v5, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_SHUTDOWN_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v6, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_SHUTDOWN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    filled-new-array/range {v0 .. v6}, [Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 2118
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    const-string v1, "LOW_SHUTDOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_SHUTDOWN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2119
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    const-string v1, "LOW_SHUTDOWN_WARN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_SHUTDOWN_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2120
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    const-string v1, "LOW_STOPCHARGE_WARN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2121
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    const-string v1, "NORMAL_CHARGE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->NORMAL_CHARGE:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2122
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    const-string v1, "HIGH_STOPCHARGE_WARN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2123
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    const-string v1, "HIGH_SHUTDOWN_WARN"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_SHUTDOWN_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2124
    new-instance v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    const-string v1, "HIGH_SHUTDOWN"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_SHUTDOWN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2117
    invoke-static {}, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->$values()[Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    move-result-object v0

    sput-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->$VALUES:[Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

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

    .line 2117
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;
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

    .line 2117
    const-class v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    return-object v0
.end method

.method public static values()[Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;
    .registers 1

    .line 2117
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->$VALUES:[Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    invoke-virtual {v0}, [Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    return-object v0
.end method
