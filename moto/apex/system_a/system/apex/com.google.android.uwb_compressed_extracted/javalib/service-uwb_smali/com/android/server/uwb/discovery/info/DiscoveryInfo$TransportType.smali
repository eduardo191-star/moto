.class public final enum Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;
.super Ljava/lang/Enum;
.source "DiscoveryInfo.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

.field public static final enum BLE:Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;
    .registers 1

    .line 35
    sget-object v0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;->BLE:Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    filled-new-array {v0}, [Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 36
    new-instance v0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    const-string v1, "BLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;->BLE:Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    .line 35
    invoke-static {}, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;->$values()[Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;->$VALUES:[Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;
    .registers 2

    .line 35
    const-class v0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;
    .registers 1

    .line 35
    sget-object v0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;->$VALUES:[Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    invoke-virtual {v0}, [Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    return-object v0
.end method
