.class abstract enum Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
.super Ljava/lang/Enum;
.source "MapMakerInternalMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4408
    name = "Strength"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

.field public static final enum STRONG:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

.field public static final enum WEAK:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;


# direct methods
.method private static synthetic $values()[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 2

    .line 249
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->STRONG:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    sget-object v1, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->WEAK:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    filled-new-array {v0, v1}, [Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 250
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength$1;

    const-string v1, "STRONG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->STRONG:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    .line 257
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength$2;

    const-string v1, "WEAK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->WEAK:Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    .line 249
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->$values()[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->$VALUES:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 249
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1;)V
    .registers 4

    .line 249
    invoke-direct {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 2

    .line 249
    const-class v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-object p0
.end method

.method public static values()[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;
    .registers 1

    .line 249
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->$VALUES:[Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    invoke-virtual {v0}, [Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$Strength;

    return-object v0
.end method


# virtual methods
.method abstract defaultEquivalence()Lcom/android/server/deviceconfig/internal/common/base/Equivalence;
.end method
