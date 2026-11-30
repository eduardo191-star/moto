.class public final enum Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;
.super Ljava/lang/Enum;
.source "AdminErrorMessage.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

.field public static final enum DATA_PACKET_LENGTH_OVERFLOW:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

.field public static final enum MESSAGE_LENGTH_OVERFLOW:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

.field public static final enum SECID_BUSY:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

.field public static final enum SECID_INTERNAL_ERROR:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

.field public static final enum SECID_INVALID:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

.field public static final enum SECID_INVALID_FOR_RESPONSE:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

.field public static final enum SECID_PROTOCOL_ERROR:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

.field public static final enum TOO_MANY_CONCURRENT_FRAGMENTED_MESSAGE_SESSIONS:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

.field private static sMap:Ljava/util/Map;


# instance fields
.field private final mValue:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;
    .registers 8

    .line 38
    sget-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->DATA_PACKET_LENGTH_OVERFLOW:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    sget-object v1, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->MESSAGE_LENGTH_OVERFLOW:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    sget-object v2, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->TOO_MANY_CONCURRENT_FRAGMENTED_MESSAGE_SESSIONS:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    sget-object v3, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_INVALID:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    sget-object v4, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_INVALID_FOR_RESPONSE:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    sget-object v5, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_BUSY:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    sget-object v6, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_PROTOCOL_ERROR:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    sget-object v7, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_INTERNAL_ERROR:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    filled-new-array/range {v0 .. v7}, [Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 6

    .line 46
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    const v1, 0x8001

    const-string v2, "DATA_PACKET_LENGTH_OVERFLOW"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->DATA_PACKET_LENGTH_OVERFLOW:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    .line 55
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    const/4 v1, 0x1

    const v2, 0x8002

    const-string v4, "MESSAGE_LENGTH_OVERFLOW"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->MESSAGE_LENGTH_OVERFLOW:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    .line 64
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    const/4 v1, 0x2

    const v2, 0x8003

    const-string v4, "TOO_MANY_CONCURRENT_FRAGMENTED_MESSAGE_SESSIONS"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->TOO_MANY_CONCURRENT_FRAGMENTED_MESSAGE_SESSIONS:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    .line 73
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    const/4 v1, 0x3

    const v2, 0x8004

    const-string v4, "SECID_INVALID"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_INVALID:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    .line 81
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    const/4 v1, 0x4

    const v2, 0x8005

    const-string v4, "SECID_INVALID_FOR_RESPONSE"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_INVALID_FOR_RESPONSE:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    .line 90
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    const/4 v1, 0x5

    const v2, 0x8006

    const-string v4, "SECID_BUSY"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_BUSY:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    .line 100
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    const/4 v1, 0x6

    const v2, 0x8007

    const-string v4, "SECID_PROTOCOL_ERROR"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_PROTOCOL_ERROR:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    .line 110
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    const/4 v1, 0x7

    const v2, 0x8008

    const-string v4, "SECID_INTERNAL_ERROR"

    invoke-direct {v0, v4, v1, v2}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->SECID_INTERNAL_ERROR:Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    .line 38
    invoke-static {}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->$values()[Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->$VALUES:[Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    .line 115
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->sMap:Ljava/util/Map;

    .line 122
    invoke-static {}, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->values()[Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    move-result-object v0

    array-length v1, v0

    :goto_7a
    if-ge v3, v1, :cond_8c

    aget-object v2, v0, v3

    .line 123
    sget-object v4, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->sMap:Ljava/util/Map;

    iget v5, v2, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->mValue:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_7a

    :cond_8c
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 117
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 118
    iput p3, p0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->mValue:I

    return-void
.end method

.method public static valueOf(I)Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;
    .registers 2

    .line 135
    sget-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->sMap:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;
    .registers 2

    .line 38
    const-class v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;
    .registers 1

    .line 38
    sget-object v0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->$VALUES:[Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    invoke-virtual {v0}, [Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 1

    .line 139
    iget p0, p0, Lcom/android/server/uwb/discovery/info/AdminErrorMessage$ErrorType;->mValue:I

    return p0
.end method
