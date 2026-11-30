.class public final enum Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;
.super Ljava/lang/Enum;
.source "SecureComponentInfo.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

.field public static final enum DISCRETE_EUICC_NONREMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

.field public static final enum DISCRETE_EUICC_REMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

.field public static final enum ESE_NONREMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

.field public static final enum INTEGRATED_EUICC_NONREMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

.field public static final enum SW_EMULATED_SC:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

.field public static final enum UICC_REMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

.field public static final enum VENDOR_PROPRIETARY:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

.field private static sMap:Ljava/util/Map;


# instance fields
.field private final mValue:I


# direct methods
.method private static synthetic $values()[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;
    .registers 7

    .line 52
    sget-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->ESE_NONREMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    sget-object v1, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->UICC_REMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    sget-object v2, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->DISCRETE_EUICC_REMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    sget-object v3, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->DISCRETE_EUICC_NONREMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    sget-object v4, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->INTEGRATED_EUICC_NONREMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    sget-object v5, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->SW_EMULATED_SC:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    sget-object v6, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->VENDOR_PROPRIETARY:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    filled-new-array/range {v0 .. v6}, [Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 6

    .line 54
    new-instance v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    const-string v1, "ESE_NONREMOVABLE"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->ESE_NONREMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    .line 56
    new-instance v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    const-string v1, "UICC_REMOVABLE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v3, v4}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->UICC_REMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    .line 58
    new-instance v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    const-string v1, "DISCRETE_EUICC_REMOVABLE"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v4, v3}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->DISCRETE_EUICC_REMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    .line 60
    new-instance v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    const-string v1, "DISCRETE_EUICC_NONREMOVABLE"

    const/4 v4, 0x4

    invoke-direct {v0, v1, v3, v4}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->DISCRETE_EUICC_NONREMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    .line 62
    new-instance v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    const-string v1, "INTEGRATED_EUICC_NONREMOVABLE"

    const/4 v3, 0x5

    invoke-direct {v0, v1, v4, v3}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->INTEGRATED_EUICC_NONREMOVABLE:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    .line 64
    new-instance v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    const-string v1, "SW_EMULATED_SC"

    const/4 v4, 0x6

    invoke-direct {v0, v1, v3, v4}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->SW_EMULATED_SC:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    .line 66
    new-instance v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    const-string v1, "VENDOR_PROPRIETARY"

    const/16 v3, 0xf

    invoke-direct {v0, v1, v4, v3}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->VENDOR_PROPRIETARY:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    .line 52
    invoke-static {}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->$values()[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->$VALUES:[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    .line 69
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->sMap:Ljava/util/Map;

    .line 76
    invoke-static {}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->values()[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    move-result-object v0

    array-length v1, v0

    :goto_5a
    if-ge v2, v1, :cond_6c

    aget-object v3, v0, v2

    .line 77
    sget-object v4, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->sMap:Ljava/util/Map;

    iget v5, v3, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->mValue:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_5a

    :cond_6c
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 71
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 72
    iput p3, p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->mValue:I

    return-void
.end method

.method public static valueOf(I)Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;
    .registers 2

    .line 89
    sget-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->sMap:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;
    .registers 2

    .line 52
    const-class v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;
    .registers 1

    .line 52
    sget-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->$VALUES:[Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    invoke-virtual {v0}, [Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    return-object v0
.end method
