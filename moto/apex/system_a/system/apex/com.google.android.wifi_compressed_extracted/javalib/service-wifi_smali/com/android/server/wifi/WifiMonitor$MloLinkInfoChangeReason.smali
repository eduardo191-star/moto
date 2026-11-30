.class public final enum Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;
.super Ljava/lang/Enum;
.source "WifiMonitor.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

.field public static final enum MULTI_LINK_DYNAMIC_RECONFIG:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

.field public static final enum MULTI_LINK_RECONFIG_AP_REMOVAL:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

.field public static final enum TID_TO_LINK_MAP:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

.field public static final enum UNKNOWN:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;
    .registers 4

    .line 158
    sget-object v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->UNKNOWN:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    sget-object v1, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->TID_TO_LINK_MAP:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    sget-object v2, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->MULTI_LINK_RECONFIG_AP_REMOVAL:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    sget-object v3, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->MULTI_LINK_DYNAMIC_RECONFIG:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 159
    new-instance v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->UNKNOWN:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    .line 160
    new-instance v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    const-string v1, "TID_TO_LINK_MAP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->TID_TO_LINK_MAP:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    .line 161
    new-instance v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    const-string v1, "MULTI_LINK_RECONFIG_AP_REMOVAL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->MULTI_LINK_RECONFIG_AP_REMOVAL:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    .line 162
    new-instance v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    const-string v1, "MULTI_LINK_DYNAMIC_RECONFIG"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->MULTI_LINK_DYNAMIC_RECONFIG:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    .line 158
    invoke-static {}, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->$values()[Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->$VALUES:[Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 158
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;
    .registers 2

    .line 158
    const-class v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;
    .registers 1

    .line 158
    sget-object v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->$VALUES:[Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    invoke-virtual {v0}, [Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    return-object v0
.end method
