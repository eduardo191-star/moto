.class final enum Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;
.super Ljava/lang/Enum;
.source "DnsManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ValidationStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

.field public static final enum FAILED:Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

.field public static final enum IN_PROGRESS:Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

.field public static final enum SUCCEEDED:Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;
    .registers 3

    .line 176
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;->IN_PROGRESS:Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;->FAILED:Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;->SUCCEEDED:Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    filled-new-array {v0, v1, v2}, [Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 177
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    const-string v1, "IN_PROGRESS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;->IN_PROGRESS:Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    .line 178
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    const-string v1, "FAILED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;->FAILED:Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    .line 179
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    const-string v1, "SUCCEEDED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;->SUCCEEDED:Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    .line 176
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;->$values()[Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;->$VALUES:[Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 176
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;
    .registers 2

    .line 176
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;
    .registers 1

    .line 176
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;->$VALUES:[Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationStatuses$ValidationStatus;

    return-object v0
.end method
