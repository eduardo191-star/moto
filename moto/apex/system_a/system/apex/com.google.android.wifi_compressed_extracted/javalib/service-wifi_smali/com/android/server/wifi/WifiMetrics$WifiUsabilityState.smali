.class public final enum Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;
.super Ljava/lang/Enum;
.source "WifiMetrics.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

.field public static final enum UNKNOWN:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

.field public static final enum UNUSABLE:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

.field public static final enum USABLE:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;
    .registers 3

    .line 362
    sget-object v0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->UNKNOWN:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    sget-object v1, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->USABLE:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    sget-object v2, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->UNUSABLE:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 362
    new-instance v0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->UNKNOWN:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    new-instance v0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    const-string v1, "USABLE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->USABLE:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    new-instance v0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    const-string v1, "UNUSABLE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->UNUSABLE:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    invoke-static {}, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->$values()[Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->$VALUES:[Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 362
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;
    .registers 2

    .line 362
    const-class v0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;
    .registers 1

    .line 362
    sget-object v0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->$VALUES:[Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    invoke-virtual {v0}, [Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    return-object v0
.end method
