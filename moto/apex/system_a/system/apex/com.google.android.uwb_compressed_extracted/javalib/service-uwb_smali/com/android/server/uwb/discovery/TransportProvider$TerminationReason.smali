.class public final enum Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;
.super Ljava/lang/Enum;
.source "TransportProvider.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

.field public static final enum CHARACTERSTIC_READ_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

.field public static final enum CHARACTERSTIC_WRITE_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

.field public static final enum DESCRIPTOR_WRITE_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

.field public static final enum REMOTE_DEVICE_MESSAGE_ERROR:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

.field public static final enum REMOTE_DEVICE_SECID_ERROR:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

.field public static final enum REMOTE_DISCONNECTED:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

.field public static final enum SERVICE_DISCOVERY_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;
    .registers 7

    .line 37
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->REMOTE_DISCONNECTED:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    sget-object v1, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->SERVICE_DISCOVERY_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    sget-object v2, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->CHARACTERSTIC_READ_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    sget-object v3, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->CHARACTERSTIC_WRITE_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    sget-object v4, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->DESCRIPTOR_WRITE_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    sget-object v5, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->REMOTE_DEVICE_MESSAGE_ERROR:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    sget-object v6, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->REMOTE_DEVICE_SECID_ERROR:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    filled-new-array/range {v0 .. v6}, [Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 39
    new-instance v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    const-string v1, "REMOTE_DISCONNECTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->REMOTE_DISCONNECTED:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    .line 41
    new-instance v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    const-string v1, "SERVICE_DISCOVERY_FAILURE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->SERVICE_DISCOVERY_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    .line 43
    new-instance v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    const-string v1, "CHARACTERSTIC_READ_FAILURE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->CHARACTERSTIC_READ_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    .line 45
    new-instance v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    const-string v1, "CHARACTERSTIC_WRITE_FAILURE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->CHARACTERSTIC_WRITE_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    .line 47
    new-instance v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    const-string v1, "DESCRIPTOR_WRITE_FAILURE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->DESCRIPTOR_WRITE_FAILURE:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    .line 49
    new-instance v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    const-string v1, "REMOTE_DEVICE_MESSAGE_ERROR"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->REMOTE_DEVICE_MESSAGE_ERROR:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    .line 51
    new-instance v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    const-string v1, "REMOTE_DEVICE_SECID_ERROR"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->REMOTE_DEVICE_SECID_ERROR:Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    .line 37
    invoke-static {}, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->$values()[Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->$VALUES:[Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;
    .registers 2

    .line 37
    const-class v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;
    .registers 1

    .line 37
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->$VALUES:[Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    invoke-virtual {v0}, [Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/discovery/TransportProvider$TerminationReason;

    return-object v0
.end method
