.class public final enum Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;
.super Ljava/lang/Enum;
.source "AdminEventMessage.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

.field public static final enum CAPABILITIES_CHANGED:Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

.field private static sMap:Ljava/util/Map;


# instance fields
.field private final mValue:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;
    .registers 1

    .line 44
    sget-object v0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->CAPABILITIES_CHANGED:Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    filled-new-array {v0}, [Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 6

    .line 52
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    const/4 v1, 0x1

    const-string v2, "CAPABILITIES_CHANGED"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->CAPABILITIES_CHANGED:Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    .line 44
    invoke-static {}, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->$values()[Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->$VALUES:[Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->sMap:Ljava/util/Map;

    .line 64
    invoke-static {}, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->values()[Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    move-result-object v0

    array-length v1, v0

    :goto_1d
    if-ge v3, v1, :cond_2f

    aget-object v2, v0, v3

    .line 65
    sget-object v4, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->sMap:Ljava/util/Map;

    iget v5, v2, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->mValue:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    :cond_2f
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 59
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 60
    iput p3, p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->mValue:I

    return-void
.end method

.method public static valueOf(I)Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;
    .registers 2

    .line 77
    sget-object v0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->sMap:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;
    .registers 2

    .line 44
    const-class v0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;
    .registers 1

    .line 44
    sget-object v0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->$VALUES:[Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    invoke-virtual {v0}, [Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 1

    .line 81
    iget p0, p0, Lcom/android/server/uwb/discovery/info/AdminEventMessage$EventType;->mValue:I

    return p0
.end method
