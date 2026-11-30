.class public final enum Lcom/android/server/wifi/coex/OverrideCategory5g;
.super Ljava/lang/Enum;
.source "OverrideCategory5g.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/coex/OverrideCategory5g;

.field public static final enum _160Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

.field public static final enum _20Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

.field public static final enum _40Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

.field public static final enum _80Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

.field public static final enum all:Lcom/android/server/wifi/coex/OverrideCategory5g;


# instance fields
.field private final rawName:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/coex/OverrideCategory5g;
    .registers 5

    .line 3
    sget-object v0, Lcom/android/server/wifi/coex/OverrideCategory5g;->all:Lcom/android/server/wifi/coex/OverrideCategory5g;

    sget-object v1, Lcom/android/server/wifi/coex/OverrideCategory5g;->_20Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    sget-object v2, Lcom/android/server/wifi/coex/OverrideCategory5g;->_40Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    sget-object v3, Lcom/android/server/wifi/coex/OverrideCategory5g;->_80Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    sget-object v4, Lcom/android/server/wifi/coex/OverrideCategory5g;->_160Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/android/server/wifi/coex/OverrideCategory5g;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 4
    new-instance v0, Lcom/android/server/wifi/coex/OverrideCategory5g;

    const-string v1, "all"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcom/android/server/wifi/coex/OverrideCategory5g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/coex/OverrideCategory5g;->all:Lcom/android/server/wifi/coex/OverrideCategory5g;

    .line 5
    new-instance v0, Lcom/android/server/wifi/coex/OverrideCategory5g;

    const/4 v1, 0x1

    const-string v2, "20Mhz"

    const-string v3, "_20Mhz"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/wifi/coex/OverrideCategory5g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/coex/OverrideCategory5g;->_20Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    .line 6
    new-instance v0, Lcom/android/server/wifi/coex/OverrideCategory5g;

    const/4 v1, 0x2

    const-string v2, "40Mhz"

    const-string v3, "_40Mhz"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/wifi/coex/OverrideCategory5g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/coex/OverrideCategory5g;->_40Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    .line 7
    new-instance v0, Lcom/android/server/wifi/coex/OverrideCategory5g;

    const/4 v1, 0x3

    const-string v2, "80Mhz"

    const-string v3, "_80Mhz"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/wifi/coex/OverrideCategory5g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/coex/OverrideCategory5g;->_80Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    .line 8
    new-instance v0, Lcom/android/server/wifi/coex/OverrideCategory5g;

    const/4 v1, 0x4

    const-string v2, "160Mhz"

    const-string v3, "_160Mhz"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/wifi/coex/OverrideCategory5g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/coex/OverrideCategory5g;->_160Mhz:Lcom/android/server/wifi/coex/OverrideCategory5g;

    .line 3
    invoke-static {}, Lcom/android/server/wifi/coex/OverrideCategory5g;->$values()[Lcom/android/server/wifi/coex/OverrideCategory5g;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/coex/OverrideCategory5g;->$VALUES:[Lcom/android/server/wifi/coex/OverrideCategory5g;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 13
    iput-object p3, p0, Lcom/android/server/wifi/coex/OverrideCategory5g;->rawName:Ljava/lang/String;

    return-void
.end method

.method static fromString(Ljava/lang/String;)Lcom/android/server/wifi/coex/OverrideCategory5g;
    .registers 6

    .line 21
    invoke-static {}, Lcom/android/server/wifi/coex/OverrideCategory5g;->values()[Lcom/android/server/wifi/coex/OverrideCategory5g;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_18

    aget-object v3, v0, v2

    .line 22
    invoke-virtual {v3}, Lcom/android/server/wifi/coex/OverrideCategory5g;->getRawName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    return-object v3

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 26
    :cond_18
    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/coex/OverrideCategory5g;
    .registers 2

    .line 3
    const-class v0, Lcom/android/server/wifi/coex/OverrideCategory5g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/coex/OverrideCategory5g;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/coex/OverrideCategory5g;
    .registers 1

    .line 3
    sget-object v0, Lcom/android/server/wifi/coex/OverrideCategory5g;->$VALUES:[Lcom/android/server/wifi/coex/OverrideCategory5g;

    invoke-virtual {v0}, [Lcom/android/server/wifi/coex/OverrideCategory5g;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/coex/OverrideCategory5g;

    return-object v0
.end method


# virtual methods
.method public getRawName()Ljava/lang/String;
    .registers 1

    .line 17
    iget-object p0, p0, Lcom/android/server/wifi/coex/OverrideCategory5g;->rawName:Ljava/lang/String;

    return-object p0
.end method
