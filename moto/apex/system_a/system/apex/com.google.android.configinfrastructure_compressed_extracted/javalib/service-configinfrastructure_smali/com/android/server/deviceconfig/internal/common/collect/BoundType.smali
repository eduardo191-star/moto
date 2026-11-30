.class public final enum Lcom/android/server/deviceconfig/internal/common/collect/BoundType;
.super Ljava/lang/Enum;
.source "BoundType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/deviceconfig/internal/common/collect/BoundType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

.field public static final enum CLOSED:Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

.field public static final enum OPEN:Lcom/android/server/deviceconfig/internal/common/collect/BoundType;


# instance fields
.field final inclusive:Z


# direct methods
.method private static synthetic $values()[Lcom/android/server/deviceconfig/internal/common/collect/BoundType;
    .registers 2

    .line 26
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->OPEN:Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    sget-object v1, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->CLOSED:Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    filled-new-array {v0, v1}, [Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 30
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    const-string v1, "OPEN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->OPEN:Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    .line 31
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    const-string v1, "CLOSED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->CLOSED:Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    .line 26
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->$values()[Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->$VALUES:[Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZ)V
    .registers 4

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 36
    iput-boolean p3, p0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->inclusive:Z

    return-void
.end method

.method static forBoolean(Z)Lcom/android/server/deviceconfig/internal/common/collect/BoundType;
    .registers 1

    if-eqz p0, :cond_5

    .line 41
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->CLOSED:Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    return-object p0

    :cond_5
    sget-object p0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->OPEN:Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/deviceconfig/internal/common/collect/BoundType;
    .registers 2

    .line 26
    const-class v0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/deviceconfig/internal/common/collect/BoundType;
    .registers 1

    .line 26
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->$VALUES:[Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    invoke-virtual {v0}, [Lcom/android/server/deviceconfig/internal/common/collect/BoundType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/deviceconfig/internal/common/collect/BoundType;

    return-object v0
.end method
