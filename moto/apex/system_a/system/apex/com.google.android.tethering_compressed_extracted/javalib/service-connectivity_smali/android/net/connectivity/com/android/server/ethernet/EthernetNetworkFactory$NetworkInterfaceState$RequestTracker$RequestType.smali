.class public final enum Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;
.super Ljava/lang/Enum;
.source "EthernetNetworkFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RequestType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

.field public static final enum GLOBAL:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

.field public static final enum LOCAL:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;
    .registers 2

    .line 441
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;->LOCAL:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;->GLOBAL:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    filled-new-array {v0, v1}, [Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 442
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    const-string v1, "LOCAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;->LOCAL:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    .line 443
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    const-string v1, "GLOBAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;->GLOBAL:Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    .line 441
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;->$values()[Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;->$VALUES:[Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 441
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;
    .registers 2

    .line 441
    const-class v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;
    .registers 1

    .line 441
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;->$VALUES:[Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/android/server/ethernet/EthernetNetworkFactory$NetworkInterfaceState$RequestTracker$RequestType;

    return-object v0
.end method
