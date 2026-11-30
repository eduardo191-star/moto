.class public final enum Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;
.super Ljava/lang/Enum;
.source "FiraConnectorMessage.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

.field public static final enum COMMAND:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

.field public static final enum COMMAND_RESPOND:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

.field public static final enum EVENT:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

.field private static sMap:Ljava/util/Map;


# instance fields
.field private final mValue:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;
    .registers 3

    .line 47
    sget-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->COMMAND:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    sget-object v1, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->EVENT:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    sget-object v2, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->COMMAND_RESPOND:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 6

    .line 48
    new-instance v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    const-string v1, "COMMAND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->COMMAND:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    .line 49
    new-instance v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    const-string v1, "EVENT"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->EVENT:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    .line 50
    new-instance v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    const-string v1, "COMMAND_RESPOND"

    const/4 v3, 0x2

    invoke-direct {v0, v1, v3, v3}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->COMMAND_RESPOND:Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    .line 47
    invoke-static {}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->$values()[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->$VALUES:[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->sMap:Ljava/util/Map;

    .line 63
    invoke-static {}, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->values()[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    move-result-object v0

    array-length v1, v0

    :goto_30
    if-ge v2, v1, :cond_42

    aget-object v3, v0, v2

    .line 64
    sget-object v4, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->sMap:Ljava/util/Map;

    iget v5, v3, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->mValue:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    :cond_42
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 58
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 59
    iput p3, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->mValue:I

    return-void
.end method

.method public static valueOf(I)Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;
    .registers 2

    .line 76
    sget-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->sMap:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;
    .registers 2

    .line 47
    const-class v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;
    .registers 1

    .line 47
    sget-object v0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->$VALUES:[Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    invoke-virtual {v0}, [Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 1

    .line 80
    iget p0, p0, Lcom/android/server/uwb/discovery/info/FiraConnectorMessage$MessageType;->mValue:I

    return p0
.end method
