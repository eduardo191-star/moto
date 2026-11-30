.class public final enum Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;
.super Ljava/lang/Enum;
.source "UwbSessionManager.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

.field public static final enum FG_STATE_CHANGE:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

.field public static final enum LOST_CONNECTION:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

.field public static final enum REQUESTED_BY_API:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

.field public static final enum UNKNOWN:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;
    .registers 4

    .line 2282
    sget-object v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->UNKNOWN:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    sget-object v1, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->LOST_CONNECTION:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    sget-object v2, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->REQUESTED_BY_API:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    sget-object v3, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->FG_STATE_CHANGE:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 2283
    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->UNKNOWN:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    const-string v1, "LOST_CONNECTION"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->LOST_CONNECTION:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    const-string v1, "REQUESTED_BY_API"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->REQUESTED_BY_API:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    new-instance v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    const-string v1, "FG_STATE_CHANGE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->FG_STATE_CHANGE:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    .line 2282
    invoke-static {}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->$values()[Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->$VALUES:[Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 2282
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;
    .registers 2

    .line 2282
    const-class v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;
    .registers 1

    .line 2282
    sget-object v0, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->$VALUES:[Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    invoke-virtual {v0}, [Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    return-object v0
.end method


# virtual methods
.method public asControleeRemovedReason()I
    .registers 2

    .line 2290
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_c

    const/4 v0, 0x2

    if-eq p0, v0, :cond_c

    const/4 p0, 0x0

    return p0

    :cond_c
    return v0
.end method
