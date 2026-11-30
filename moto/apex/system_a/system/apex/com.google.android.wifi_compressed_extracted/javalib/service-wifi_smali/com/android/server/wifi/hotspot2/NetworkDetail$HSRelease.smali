.class public final enum Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;
.super Ljava/lang/Enum;
.source "NetworkDetail.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

.field public static final enum R1:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

.field public static final enum R2:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

.field public static final enum R3:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

.field public static final enum Unknown:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;
    .registers 4

    .line 51
    sget-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->R1:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    sget-object v1, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->R2:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    sget-object v2, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->R3:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    sget-object v3, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->Unknown:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 52
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    const-string v1, "R1"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->R1:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    .line 53
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    const-string v1, "R2"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->R2:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    .line 54
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    const-string v1, "R3"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->R3:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    .line 55
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    const-string v1, "Unknown"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->Unknown:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    .line 51
    invoke-static {}, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->$values()[Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->$VALUES:[Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 51
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;
    .registers 2

    .line 51
    const-class v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;
    .registers 1

    .line 51
    sget-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->$VALUES:[Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    invoke-virtual {v0}, [Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    return-object v0
.end method
