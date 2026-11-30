.class public final enum Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;
.super Ljava/lang/Enum;
.source "NetworkNotificationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NotificationType"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType$Holder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

.field public static final enum LOST_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

.field public static final enum NETWORK_SWITCH:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

.field public static final enum NO_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

.field public static final enum PARTIAL_CONNECTIVITY:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

.field public static final enum PRIVATE_DNS_BROKEN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

.field public static final enum SIGN_IN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;


# instance fields
.field public final eventId:I


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;
    .registers 6

    .line 56
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->LOST_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NETWORK_SWITCH:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NO_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->PARTIAL_CONNECTIVITY:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->SIGN_IN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    sget-object v5, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->PRIVATE_DNS_BROKEN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    filled-new-array/range {v0 .. v5}, [Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 57
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    const/4 v1, 0x0

    const/16 v2, 0x2e6

    const-string v3, "LOST_INTERNET"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->LOST_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    .line 58
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    const/4 v1, 0x1

    const/16 v2, 0x2e7

    const-string v3, "NETWORK_SWITCH"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NETWORK_SWITCH:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    .line 59
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    const/4 v1, 0x2

    const/16 v2, 0x2e5

    const-string v3, "NO_INTERNET"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NO_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    .line 60
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    const/4 v1, 0x3

    const/16 v2, 0x2e9

    const-string v3, "PARTIAL_CONNECTIVITY"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->PARTIAL_CONNECTIVITY:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    .line 61
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    const/4 v1, 0x4

    const/16 v2, 0x2e4

    const-string v3, "SIGN_IN"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->SIGN_IN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    .line 62
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    const/4 v1, 0x5

    const/16 v2, 0x2ea

    const-string v3, "PRIVATE_DNS_BROKEN"

    invoke-direct {v0, v3, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->PRIVATE_DNS_BROKEN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    .line 56
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->$values()[Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->$VALUES:[Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 66
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 67
    iput p3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->eventId:I

    .line 68
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType$Holder;->-$$Nest$sfgetsIdToTypeMap()Landroid/util/SparseArray;

    move-result-object p1

    invoke-virtual {p1, p3, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public static getFromId(I)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;
    .registers 2

    .line 76
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType$Holder;->-$$Nest$sfgetsIdToTypeMap()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;
    .registers 2

    .line 56
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;
    .registers 1

    .line 56
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->$VALUES:[Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    return-object v0
.end method
