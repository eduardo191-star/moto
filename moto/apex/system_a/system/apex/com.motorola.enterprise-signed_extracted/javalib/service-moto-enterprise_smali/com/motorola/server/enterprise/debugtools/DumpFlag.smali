.class public final enum Lcom/motorola/server/enterprise/debugtools/DumpFlag;
.super Ljava/lang/Enum;
.source "DumpFlag.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/motorola/server/enterprise/debugtools/DumpFlag;

.field public static final enum ALL:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

.field public static final enum CONNECTIVITY_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

.field public static final enum CUSTOMIZATION_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

.field public static final enum DEBUG_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

.field public static final enum PROVISIONING:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

.field public static final enum SYSTEM_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

.field public static final enum VERSION:Lcom/motorola/server/enterprise/debugtools/DumpFlag;


# instance fields
.field private final featureType:Ljava/lang/String;

.field private final flag:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/motorola/server/enterprise/debugtools/DumpFlag;
    .registers 7

    .line 9
    sget-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->ALL:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    sget-object v1, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->VERSION:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    sget-object v2, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->PROVISIONING:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    sget-object v3, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->SYSTEM_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    sget-object v4, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->CONNECTIVITY_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    sget-object v5, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->CUSTOMIZATION_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    sget-object v6, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->DEBUG_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    filled-new-array/range {v0 .. v6}, [Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 10
    new-instance v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    const/4 v1, 0x0

    const-string v2, "--all"

    const-string v3, "ALL"

    invoke-direct {v0, v3, v1, v2}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->ALL:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    .line 11
    new-instance v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    const/4 v1, 0x1

    const-string v2, "--version"

    const-string v3, "VERSION"

    invoke-direct {v0, v3, v1, v2}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->VERSION:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    .line 12
    new-instance v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    const/4 v1, 0x2

    const-string v2, "--provisioning"

    const-string v3, "PROVISIONING"

    invoke-direct {v0, v3, v1, v2}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->PROVISIONING:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    .line 13
    new-instance v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    const-string v1, "--system-features"

    const-string v2, "System"

    const-string v3, "SYSTEM_FEATURES"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->SYSTEM_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    .line 14
    new-instance v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    const-string v1, "--connectivity-features"

    const-string v2, "Connectivity"

    const-string v3, "CONNECTIVITY_FEATURES"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->CONNECTIVITY_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    .line 15
    new-instance v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    const-string v1, "--customization-features"

    const-string v2, "Customization"

    const-string v3, "CUSTOMIZATION_FEATURES"

    const/4 v4, 0x5

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->CUSTOMIZATION_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    .line 16
    new-instance v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    const-string v1, "--debug-features"

    const-string v2, "Debug"

    const-string v3, "DEBUG_FEATURES"

    const/4 v4, 0x6

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->DEBUG_FEATURES:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    .line 9
    invoke-static {}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->$values()[Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->$VALUES:[Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 22
    iput-object p3, p0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->flag:Ljava/lang/String;

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->featureType:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    iput-object p3, p0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->flag:Ljava/lang/String;

    .line 28
    iput-object p4, p0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->featureType:Ljava/lang/String;

    return-void
.end method

.method public static fromString(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/DumpFlag;
    .registers 6

    .line 40
    invoke-static {}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->values()[Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_18

    aget-object v3, v0, v2

    .line 41
    invoke-virtual {v3}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->getFlag()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    return-object v3

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_18
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/DumpFlag;
    .registers 2

    .line 9
    const-class v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    return-object p0
.end method

.method public static values()[Lcom/motorola/server/enterprise/debugtools/DumpFlag;
    .registers 1

    .line 9
    sget-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->$VALUES:[Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    invoke-virtual {v0}, [Lcom/motorola/server/enterprise/debugtools/DumpFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    return-object v0
.end method


# virtual methods
.method public getFeatureType()Ljava/lang/String;
    .registers 1

    .line 36
    iget-object p0, p0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->featureType:Ljava/lang/String;

    return-object p0
.end method

.method public getFlag()Ljava/lang/String;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->flag:Ljava/lang/String;

    return-object p0
.end method
