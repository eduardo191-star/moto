.class final enum Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;
.super Ljava/lang/Enum;
.source "AbstractIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

.field public static final enum DONE:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

.field public static final enum FAILED:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

.field public static final enum NOT_READY:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

.field public static final enum READY:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;


# direct methods
.method private static synthetic $values()[Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;
    .registers 4

    .line 73
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->READY:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    sget-object v1, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->NOT_READY:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    sget-object v2, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->DONE:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    sget-object v3, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->FAILED:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 75
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    const-string v1, "READY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->READY:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    .line 78
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    const-string v1, "NOT_READY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->NOT_READY:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    .line 81
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    const-string v1, "DONE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->DONE:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    .line 84
    new-instance v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    const-string v1, "FAILED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->FAILED:Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    .line 73
    invoke-static {}, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->$values()[Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->$VALUES:[Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 73
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;
    .registers 2

    .line 73
    const-class v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    return-object p0
.end method

.method public static values()[Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;
    .registers 1

    .line 73
    sget-object v0, Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->$VALUES:[Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    invoke-virtual {v0}, [Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/deviceconfig/internal/common/collect/AbstractIterator$State;

    return-object v0
.end method
