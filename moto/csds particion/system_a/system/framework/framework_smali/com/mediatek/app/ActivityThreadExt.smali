.class public Lcom/mediatek/app/ActivityThreadExt;
.super Ljava/lang/Object;
.source "ActivityThreadExt.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist enableActivityThreadLog(Landroid/app/ActivityThread;)V
    .registers 7
    .param p0, "activityThread"    # Landroid/app/ActivityThread;

    .line 50
    const/4 v0, 0x0

    const-string v1, "persist.vendor.sys.activitylog"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 51
    .local v0, "activitylog":Ljava/lang/String;
    if-eqz v0, :cond_52

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_52

    .line 52
    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_4f

    .line 53
    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-gt v4, v5, :cond_4f

    .line 54
    const/4 v1, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 55
    .local v1, "option":Ljava/lang/String;
    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 56
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    .line 55
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 57
    .local v2, "enable":Ljava/lang/String;
    const-string v3, "on"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 58
    .local v3, "isEnable":Z
    const-string v4, "x"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4e

    .line 59
    invoke-static {v3, p0}, Lcom/mediatek/app/ActivityThreadExt;->enableActivityThreadLog(ZLandroid/app/ActivityThread;)V

    .line 61
    .end local v1    # "option":Ljava/lang/String;
    .end local v2    # "enable":Ljava/lang/String;
    .end local v3    # "isEnable":Z
    :cond_4e
    goto :goto_52

    .line 62
    :cond_4f
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    :cond_52
    :goto_52
    return-void
.end method

.method public static blacklist enableActivityThreadLog(ZLandroid/app/ActivityThread;)V
    .registers 2
    .param p0, "isEnable"    # Z
    .param p1, "activityThread"    # Landroid/app/ActivityThread;

    .line 68
    sput-boolean p0, Landroid/app/ActivityThread;->localLOGV:Z

    .line 69
    sput-boolean p0, Landroid/app/ActivityThread;->DEBUG_MESSAGES:Z

    .line 70
    sput-boolean p0, Landroid/app/ActivityThread;->DEBUG_BROADCAST:Z

    .line 71
    sput-boolean p0, Landroid/app/ActivityThread;->DEBUG_RESULTS:Z

    .line 72
    sput-boolean p0, Landroid/app/ActivityThread;->DEBUG_BACKUP:Z

    .line 73
    sput-boolean p0, Landroid/app/ActivityThread;->DEBUG_CONFIGURATION:Z

    .line 74
    sput-boolean p0, Landroid/app/ActivityThread;->DEBUG_SERVICE:Z

    .line 75
    sput-boolean p0, Landroid/app/ActivityThread;->DEBUG_MEMORY_TRIM:Z

    .line 76
    sput-boolean p0, Landroid/app/ActivityThread;->DEBUG_PROVIDER:Z

    .line 77
    sput-boolean p0, Landroid/app/ActivityThread;->DEBUG_ORDER:Z

    .line 78
    return-void
.end method

.method public static blacklist hintBoostFWKActivityResumed(Landroid/app/Activity;)V
    .registers 4
    .param p0, "activity"    # Landroid/app/Activity;

    .line 81
    if-nez p0, :cond_3

    .line 82
    return-void

    .line 85
    :cond_3
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    new-instance v1, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;

    const/4 v2, 0x3

    invoke-direct {v1, v2, v2, p0}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;-><init>(IILandroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 91
    return-void
.end method
