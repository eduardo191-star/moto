.class public final enum Lcom/android/server/wifi/coex/OverrideCategory2g;
.super Ljava/lang/Enum;
.source "OverrideCategory2g.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/coex/OverrideCategory2g;

.field public static final enum all:Lcom/android/server/wifi/coex/OverrideCategory2g;


# instance fields
.field private final rawName:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/coex/OverrideCategory2g;
    .registers 1

    .line 3
    sget-object v0, Lcom/android/server/wifi/coex/OverrideCategory2g;->all:Lcom/android/server/wifi/coex/OverrideCategory2g;

    filled-new-array {v0}, [Lcom/android/server/wifi/coex/OverrideCategory2g;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 4
    new-instance v0, Lcom/android/server/wifi/coex/OverrideCategory2g;

    const-string v1, "all"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcom/android/server/wifi/coex/OverrideCategory2g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/coex/OverrideCategory2g;->all:Lcom/android/server/wifi/coex/OverrideCategory2g;

    .line 3
    invoke-static {}, Lcom/android/server/wifi/coex/OverrideCategory2g;->$values()[Lcom/android/server/wifi/coex/OverrideCategory2g;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/coex/OverrideCategory2g;->$VALUES:[Lcom/android/server/wifi/coex/OverrideCategory2g;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 9
    iput-object p3, p0, Lcom/android/server/wifi/coex/OverrideCategory2g;->rawName:Ljava/lang/String;

    return-void
.end method

.method static fromString(Ljava/lang/String;)Lcom/android/server/wifi/coex/OverrideCategory2g;
    .registers 6

    .line 17
    invoke-static {}, Lcom/android/server/wifi/coex/OverrideCategory2g;->values()[Lcom/android/server/wifi/coex/OverrideCategory2g;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_18

    aget-object v3, v0, v2

    .line 18
    invoke-virtual {v3}, Lcom/android/server/wifi/coex/OverrideCategory2g;->getRawName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    return-object v3

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 22
    :cond_18
    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/coex/OverrideCategory2g;
    .registers 2

    .line 3
    const-class v0, Lcom/android/server/wifi/coex/OverrideCategory2g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/coex/OverrideCategory2g;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/coex/OverrideCategory2g;
    .registers 1

    .line 3
    sget-object v0, Lcom/android/server/wifi/coex/OverrideCategory2g;->$VALUES:[Lcom/android/server/wifi/coex/OverrideCategory2g;

    invoke-virtual {v0}, [Lcom/android/server/wifi/coex/OverrideCategory2g;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/coex/OverrideCategory2g;

    return-object v0
.end method


# virtual methods
.method public getRawName()Ljava/lang/String;
    .registers 1

    .line 13
    iget-object p0, p0, Lcom/android/server/wifi/coex/OverrideCategory2g;->rawName:Ljava/lang/String;

    return-object p0
.end method
