.class final enum Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;
.super Ljava/lang/Enum;
.source "ActivityTaskManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/ActivityTaskManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "RefreshRateConfig"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

.field public static final enum RATE_120:Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

.field public static final enum RATE_60:Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

.field public static final enum RATE_90:Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;


# instance fields
.field public final maxRate:F

.field public final minRate:F

.field public final packageNames:[Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;
    .registers 3

    .line 5032
    sget-object v0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->RATE_90:Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    sget-object v1, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->RATE_120:Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    sget-object v2, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->RATE_60:Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 13

    .line 5033
    new-instance v6, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    const-string v0, "com.google.android.calculator"

    const-string v1, "com.google.android.apps.messaging"

    const-string v2, "com.motorola.launcher3"

    const-string v3, "com.google.android.contacts"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v1, "RATE_90"

    const/4 v2, 0x0

    const/high16 v3, 0x42700000    # 60.0f

    const/high16 v4, 0x42b40000    # 90.0f

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;-><init>(Ljava/lang/String;IFF[Ljava/lang/String;)V

    sput-object v6, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->RATE_90:Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    .line 5038
    new-instance v0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    const-string v1, "com.android.settings"

    const-string v2, "com.google.android.deskclock"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v12

    const-string v8, "RATE_120"

    const/4 v9, 0x1

    const/high16 v10, 0x42700000    # 60.0f

    const/high16 v11, 0x42f00000    # 120.0f

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;-><init>(Ljava/lang/String;IFF[Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->RATE_120:Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    .line 5041
    new-instance v0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    const/4 v1, 0x0

    new-array v6, v1, [Ljava/lang/String;

    const-string v2, "RATE_60"

    const/4 v3, 0x2

    const/high16 v4, 0x42700000    # 60.0f

    const/high16 v5, 0x42700000    # 60.0f

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;-><init>(Ljava/lang/String;IFF[Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->RATE_60:Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    .line 5032
    invoke-static {}, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->$values()[Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    move-result-object v0

    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->$VALUES:[Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    return-void
.end method

.method private varargs constructor <init>(Ljava/lang/String;IFF[Ljava/lang/String;)V
    .registers 6
    .param p3, "minRate"    # F
    .param p4, "maxRate"    # F
    .param p5, "packageNames"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 5048
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 5049
    iput p3, p0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->minRate:F

    .line 5050
    iput p4, p0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->maxRate:F

    .line 5051
    iput-object p5, p0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->packageNames:[Ljava/lang/String;

    .line 5052
    return-void
.end method

.method public static getDefaultRefreshRateConfig()Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;
    .registers 1

    .line 5072
    sget-object v0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->RATE_60:Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    return-object v0
.end method

.method public static getRefreshRateConfig(Ljava/lang/String;)Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;
    .registers 12
    .param p0, "packageName"    # Ljava/lang/String;

    .line 5060
    invoke-static {}, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->getDefaultRefreshRateConfig()Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    move-result-object v0

    .line 5061
    .local v0, "defaultRateConfig":Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    goto :goto_39

    .line 5062
    :cond_d
    invoke-static {}, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->values()[Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    if-ge v4, v2, :cond_38

    aget-object v5, v1, v4

    .line 5063
    .local v5, "rrc":Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;
    iget-object v6, v5, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->packageNames:[Ljava/lang/String;

    if-eqz v6, :cond_21

    iget-object v6, v5, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->packageNames:[Ljava/lang/String;

    array-length v6, v6

    if-nez v6, :cond_22

    :cond_21
    goto :goto_35

    .line 5064
    :cond_22
    iget-object v6, v5, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->packageNames:[Ljava/lang/String;

    array-length v7, v6

    move v8, v3

    :goto_26
    nop

    if-ge v8, v7, :cond_35

    aget-object v9, v6, v8

    .line 5065
    .local v9, "p":Ljava/lang/String;
    invoke-virtual {v9, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_32

    return-object v5

    .line 5064
    .end local v9    # "p":Ljava/lang/String;
    :cond_32
    add-int/lit8 v8, v8, 0x1

    goto :goto_26

    .line 5062
    .end local v5    # "rrc":Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;
    :cond_35
    :goto_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 5068
    :cond_38
    return-object v0

    .line 5061
    :goto_39
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 5032
    const-class v0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    return-object v0
.end method

.method public static values()[Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;
    .registers 1

    .line 5032
    sget-object v0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->$VALUES:[Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    invoke-virtual {v0}, [Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 5056
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "(minRate "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->minRate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", maxRate "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wm/ActivityTaskManagerService$RefreshRateConfig;->maxRate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
