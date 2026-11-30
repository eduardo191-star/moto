.class public final enum Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;
.super Ljava/lang/Enum;
.source "SecureComponentInfo.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

.field public static final enum FIRA_OOB_ADMINISTRATIVE_PROTOCOL:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

.field public static final enum ISO_IEC_7816_4:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

.field public static final enum VENDOR_PROPRIETARY:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

.field private static sMap:Ljava/util/Map;


# instance fields
.field private final mValue:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;
    .registers 3

    .line 102
    sget-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->FIRA_OOB_ADMINISTRATIVE_PROTOCOL:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    sget-object v1, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->ISO_IEC_7816_4:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    sget-object v2, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->VENDOR_PROPRIETARY:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 6

    .line 104
    new-instance v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    const-string v1, "FIRA_OOB_ADMINISTRATIVE_PROTOCOL"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->FIRA_OOB_ADMINISTRATIVE_PROTOCOL:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    .line 106
    new-instance v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    const-string v1, "ISO_IEC_7816_4"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v3, v4}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->ISO_IEC_7816_4:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    .line 108
    new-instance v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    const-string v1, "VENDOR_PROPRIETARY"

    const/16 v3, 0xf

    invoke-direct {v0, v1, v4, v3}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->VENDOR_PROPRIETARY:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    .line 102
    invoke-static {}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->$values()[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->$VALUES:[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    .line 111
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->sMap:Ljava/util/Map;

    .line 118
    invoke-static {}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->values()[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    move-result-object v0

    array-length v1, v0

    :goto_32
    if-ge v2, v1, :cond_44

    aget-object v3, v0, v2

    .line 119
    sget-object v4, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->sMap:Ljava/util/Map;

    iget v5, v3, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->mValue:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_32

    :cond_44
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 113
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 114
    iput p3, p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->mValue:I

    return-void
.end method

.method public static valueOf(I)Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;
    .registers 2

    .line 132
    sget-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->sMap:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;
    .registers 2

    .line 102
    const-class v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;
    .registers 1

    .line 102
    sget-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->$VALUES:[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    invoke-virtual {v0}, [Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    return-object v0
.end method
