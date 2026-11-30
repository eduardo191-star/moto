.class Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;
.super Ljava/lang/Object;
.source "RefreshRatePolicy.java"

# interfaces
.implements Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->registerActivityListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onActivityPaused(Landroid/content/Context;)V
    .registers 5
    .param p1, "c"    # Landroid/content/Context;

    .line 235
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmActiveRefreshScenario(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 236
    const-string v0, "onActivityPaused"

    const-string v1, "M-ProMotion"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmActiveRefreshScenario(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->setActivityStopped(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    .line 238
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmActiveRefreshScenario(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$mcheckIfActivityStopped(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 239
    const-string v0, "Activity paused , Disable msync while flinging"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    :cond_2c
    return-void
.end method

.method public blacklist onChange(Landroid/content/Context;)V
    .registers 9
    .param p1, "c"    # Landroid/content/Context;

    .line 187
    const-string v0, "Activity Changed"

    const-string v1, "M-ProMotion"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmMSyncSupportedByProcess(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Z

    move-result v0

    if-eqz v0, :cond_144

    if-eqz p1, :cond_144

    instance-of v0, p1, Landroid/app/Activity;

    if-nez v0, :cond_17

    goto/16 :goto_144

    .line 190
    :cond_17
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->updateCurrentActivityName(Landroid/content/Context;)V

    .line 191
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->isSameActivity(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_52

    .line 192
    const-string v0, "Not same activity, Clear context info"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmActiveRefreshScenario(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;)V

    .line 194
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmActiveReEventScenario(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Lcom/mediatek/boostfwk/scenario/refreshrate/EventScenario;)V

    .line 195
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmVelocityTracker(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Landroid/view/VelocityTracker;

    move-result-object v0

    if-eqz v0, :cond_52

    .line 196
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmVelocityTracker(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Landroid/view/VelocityTracker;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 197
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmVelocityTracker(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Landroid/view/VelocityTracker;)V

    .line 201
    :cond_52
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmIsDataInited(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Z

    move-result v0

    if-eqz v0, :cond_5b

    return-void

    .line 202
    :cond_5b
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->initHardwareSupportRefreshRate(Landroid/content/Context;)V

    .line 203
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->initMSync3SupportRefreshRate()Z

    .line 204
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v0}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->initPackageInfo(Landroid/content/Context;)V

    .line 206
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getFlingSupportedRefreshRate()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmFlingSupportedRefreshRate(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ljava/util/ArrayList;)V

    .line 207
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getFlingRefreshRateChangeGap()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmFlingRefreshRateChangeGap(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ljava/util/ArrayList;)V

    .line 208
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getFlingRefreshRateTimeOffset()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmFlingRefreshRateTimeOffset(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ljava/util/ArrayList;)V

    .line 209
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v2

    .line 210
    invoke-virtual {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getFlingSupportedRefreshRateCount()I

    move-result v2

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmFlingSupportRefreshRateCount(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;I)V

    .line 211
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getFlingRefreshRateVSyncTime()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmFlingRefreshRateVsyncTime(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ljava/util/ArrayList;)V

    .line 212
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getFlingVelocityThreshhold()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmFlingVelocityThreshhold(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ljava/util/ArrayList;)V

    .line 213
    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    iget-object v2, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmFlingSupportedRefreshRate(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Ljava/util/ArrayList;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v3}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRateInfo(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;

    move-result-object v3

    .line 214
    invoke-virtual {v3}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRateInfo;->getSlowScrollRefreshRate()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 213
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v0, v2}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmLowSpeedRefreshRateIndex(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;I)V

    .line 216
    const-string v0, "com.mediatek.msync.RefreshRatePolicyExt"

    .line 217
    .local v0, "className":Ljava/lang/String;
    const-string v2, "/system/framework/msync-lib.jar"

    .line 218
    .local v2, "classPath":Ljava/lang/String;
    const/4 v3, 0x0

    .line 220
    .local v3, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_f2
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    new-instance v5, Ldalvik/system/PathClassLoader;

    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-direct {v5, v2, v6}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    invoke-static {v4, v5}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmClassLoader(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Ldalvik/system/PathClassLoader;)V

    .line 221
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v4}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmClassLoader(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Ldalvik/system/PathClassLoader;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v0, v5, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    move-object v3, v4

    .line 222
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    invoke-static {v4, v5}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmRefreshRatePolicyExt(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;)V

    .line 223
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v4}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRatePolicyExt(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    move-result-object v4

    if-eqz v4, :cond_136

    .line 224
    iget-object v4, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v4}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmRefreshRatePolicyExt(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    invoke-static {v5}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fgetmFlingVelocityThreshhold(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/mediatek/boostfwk/policy/refreshrate/IRefreshRateEx;->setVeloctiyThreshhold(Ljava/util/ArrayList;)V
    :try_end_136
    .catch Ljava/lang/Exception; {:try_start_f2 .. :try_end_136} :catch_137

    .line 228
    :cond_136
    goto :goto_13d

    .line 226
    :catch_137
    move-exception v4

    .line 227
    .local v4, "e":Ljava/lang/Exception;
    const-string v5, "msync-lib.jar not exits"

    invoke-static {v1, v5}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLoge(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_13d
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy$1;->this$0:Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;

    const/4 v4, 0x1

    invoke-static {v1, v4}, Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;->-$$Nest$fputmIsDataInited(Lcom/mediatek/boostfwk/policy/refreshrate/RefreshRatePolicy;Z)V

    .line 231
    return-void

    .line 188
    .end local v0    # "className":Ljava/lang/String;
    .end local v2    # "classPath":Ljava/lang/String;
    .end local v3    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_144
    :goto_144
    return-void
.end method
