.class public final enum Lcom/android/server/wifi/coex/RatType;
.super Ljava/lang/Enum;
.source "RatType.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/coex/RatType;

.field public static final enum LTE:Lcom/android/server/wifi/coex/RatType;

.field public static final enum NR:Lcom/android/server/wifi/coex/RatType;


# instance fields
.field private final rawName:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/coex/RatType;
    .registers 2

    .line 3
    sget-object v0, Lcom/android/server/wifi/coex/RatType;->LTE:Lcom/android/server/wifi/coex/RatType;

    sget-object v1, Lcom/android/server/wifi/coex/RatType;->NR:Lcom/android/server/wifi/coex/RatType;

    filled-new-array {v0, v1}, [Lcom/android/server/wifi/coex/RatType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 4
    new-instance v0, Lcom/android/server/wifi/coex/RatType;

    const-string v1, "LTE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcom/android/server/wifi/coex/RatType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/coex/RatType;->LTE:Lcom/android/server/wifi/coex/RatType;

    .line 5
    new-instance v0, Lcom/android/server/wifi/coex/RatType;

    const-string v1, "NR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v1}, Lcom/android/server/wifi/coex/RatType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/coex/RatType;->NR:Lcom/android/server/wifi/coex/RatType;

    .line 3
    invoke-static {}, Lcom/android/server/wifi/coex/RatType;->$values()[Lcom/android/server/wifi/coex/RatType;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/coex/RatType;->$VALUES:[Lcom/android/server/wifi/coex/RatType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 10
    iput-object p3, p0, Lcom/android/server/wifi/coex/RatType;->rawName:Ljava/lang/String;

    return-void
.end method

.method static fromString(Ljava/lang/String;)Lcom/android/server/wifi/coex/RatType;
    .registers 6

    .line 18
    invoke-static {}, Lcom/android/server/wifi/coex/RatType;->values()[Lcom/android/server/wifi/coex/RatType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_18

    aget-object v3, v0, v2

    .line 19
    invoke-virtual {v3}, Lcom/android/server/wifi/coex/RatType;->getRawName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    return-object v3

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 23
    :cond_18
    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/coex/RatType;
    .registers 2

    .line 3
    const-class v0, Lcom/android/server/wifi/coex/RatType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/coex/RatType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/coex/RatType;
    .registers 1

    .line 3
    sget-object v0, Lcom/android/server/wifi/coex/RatType;->$VALUES:[Lcom/android/server/wifi/coex/RatType;

    invoke-virtual {v0}, [Lcom/android/server/wifi/coex/RatType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/coex/RatType;

    return-object v0
.end method


# virtual methods
.method public getRawName()Ljava/lang/String;
    .registers 1

    .line 14
    iget-object p0, p0, Lcom/android/server/wifi/coex/RatType;->rawName:Ljava/lang/String;

    return-object p0
.end method
