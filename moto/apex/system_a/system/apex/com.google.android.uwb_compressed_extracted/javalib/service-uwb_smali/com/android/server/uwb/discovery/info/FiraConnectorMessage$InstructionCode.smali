.class public final enum Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;
.super Ljava/lang/Enum;
.source "FiraConnectorMessage.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

.field public static final enum DATA_EXCHANGE:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

.field public static final enum ERROR_INDICATION:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

.field private static sMap:Ljava/util/Map;


# instance fields
.field private final mValue:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;
    .registers 2

    .line 87
    sget-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->DATA_EXCHANGE:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    sget-object v1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->ERROR_INDICATION:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    filled-new-array {v0, v1}, [Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 6

    .line 88
    new-instance v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    const-string v1, "DATA_EXCHANGE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->DATA_EXCHANGE:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    .line 89
    new-instance v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    const-string v1, "ERROR_INDICATION"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->ERROR_INDICATION:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    .line 87
    invoke-static {}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->$values()[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->$VALUES:[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    .line 95
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->sMap:Ljava/util/Map;

    .line 102
    invoke-static {}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->values()[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    move-result-object v0

    array-length v1, v0

    :goto_26
    if-ge v2, v1, :cond_38

    aget-object v3, v0, v2

    .line 103
    sget-object v4, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->sMap:Ljava/util/Map;

    iget v5, v3, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->mValue:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    :cond_38
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 97
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 98
    iput p3, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->mValue:I

    return-void
.end method

.method public static valueOf(I)Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;
    .registers 2

    .line 115
    sget-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->sMap:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;
    .registers 2

    .line 87
    const-class v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;
    .registers 1

    .line 87
    sget-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->$VALUES:[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    invoke-virtual {v0}, [Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 1

    .line 119
    iget p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$InstructionCode;->mValue:I

    return p0
.end method
