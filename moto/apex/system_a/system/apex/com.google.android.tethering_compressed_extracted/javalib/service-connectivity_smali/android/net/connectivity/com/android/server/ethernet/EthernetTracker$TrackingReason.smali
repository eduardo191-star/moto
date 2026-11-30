.class public final enum Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;
.super Ljava/lang/Enum;
.source "EthernetTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TrackingReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

.field public static final enum NCM:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

.field public static final enum REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;
    .registers 2

    .line 212
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    sget-object v1, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->NCM:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    filled-new-array {v0, v1}, [Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 214
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    const-string v1, "REGEX"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->REGEX:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    .line 216
    new-instance v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    const-string v1, "NCM"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->NCM:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    .line 212
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->$values()[Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->$VALUES:[Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 212
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;
    .registers 2

    .line 212
    const-class v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;
    .registers 1

    .line 212
    sget-object v0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->$VALUES:[Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TrackingReason;

    return-object v0
.end method
