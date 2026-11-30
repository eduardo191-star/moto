.class public final enum Lcom/android/server/wifi/hotspot2/PasspointMatch;
.super Ljava/lang/Enum;
.source "PasspointMatch.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/hotspot2/PasspointMatch;

.field public static final enum Declined:Lcom/android/server/wifi/hotspot2/PasspointMatch;

.field public static final enum HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

.field public static final enum Incomplete:Lcom/android/server/wifi/hotspot2/PasspointMatch;

.field public static final enum None:Lcom/android/server/wifi/hotspot2/PasspointMatch;

.field public static final enum RoamingProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/hotspot2/PasspointMatch;
    .registers 5

    .line 3
    sget-object v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    sget-object v1, Lcom/android/server/wifi/hotspot2/PasspointMatch;->RoamingProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    sget-object v2, Lcom/android/server/wifi/hotspot2/PasspointMatch;->Incomplete:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    sget-object v3, Lcom/android/server/wifi/hotspot2/PasspointMatch;->None:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    sget-object v4, Lcom/android/server/wifi/hotspot2/PasspointMatch;->Declined:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/server/wifi/hotspot2/PasspointMatch;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 4
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;

    const-string v1, "HomeProvider"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointMatch;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->HomeProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    .line 5
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;

    const-string v1, "RoamingProvider"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointMatch;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->RoamingProvider:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    .line 6
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;

    const-string v1, "Incomplete"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointMatch;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->Incomplete:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    .line 7
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;

    const-string v1, "None"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointMatch;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->None:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    .line 8
    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;

    const-string v1, "Declined"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointMatch;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->Declined:Lcom/android/server/wifi/hotspot2/PasspointMatch;

    .line 3
    invoke-static {}, Lcom/android/server/wifi/hotspot2/PasspointMatch;->$values()[Lcom/android/server/wifi/hotspot2/PasspointMatch;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->$VALUES:[Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/hotspot2/PasspointMatch;
    .registers 2

    .line 3
    const-class v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/hotspot2/PasspointMatch;
    .registers 1

    .line 3
    sget-object v0, Lcom/android/server/wifi/hotspot2/PasspointMatch;->$VALUES:[Lcom/android/server/wifi/hotspot2/PasspointMatch;

    invoke-virtual {v0}, [Lcom/android/server/wifi/hotspot2/PasspointMatch;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/hotspot2/PasspointMatch;

    return-object v0
.end method
