.class public final enum Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;
.super Ljava/lang/Enum;
.source "AfcLocationUtil.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

.field public static final enum INSIDE_AFC_LOCATION:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

.field public static final enum ON_BORDER:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

.field public static final enum OUTSIDE_AFC_LOCATION:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;
    .registers 3

    .line 30
    sget-object v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->INSIDE_AFC_LOCATION:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    sget-object v1, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->ON_BORDER:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    sget-object v2, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->OUTSIDE_AFC_LOCATION:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 31
    new-instance v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    const-string v1, "INSIDE_AFC_LOCATION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->INSIDE_AFC_LOCATION:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    .line 32
    new-instance v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    const-string v1, "ON_BORDER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->ON_BORDER:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    .line 33
    new-instance v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    const-string v1, "OUTSIDE_AFC_LOCATION"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->OUTSIDE_AFC_LOCATION:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    .line 30
    invoke-static {}, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->$values()[Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->$VALUES:[Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;
    .registers 2

    .line 30
    const-class v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;
    .registers 1

    .line 30
    sget-object v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->$VALUES:[Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    invoke-virtual {v0}, [Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    return-object v0
.end method
