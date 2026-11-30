.class public Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;
.super Ljava/lang/Object;
.source "ActivityInfo.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/info/ActivityInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ActivityStateListener"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/info/ActivityInfo;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/boostfwk/info/ActivityInfo;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/info/ActivityInfo;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 311
    iput-object p1, p0, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;->this$0:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .line 314
    return-void
.end method

.method public whitelist onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 318
    return-void
.end method

.method public whitelist onActivityPaused(Landroid/app/Activity;)V
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;

    .line 334
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;->this$0:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-static {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->-$$Nest$fgetmActivityCount(Lcom/mediatek/boostfwk/info/ActivityInfo;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->-$$Nest$fputmActivityCount(Lcom/mediatek/boostfwk/info/ActivityInfo;I)V

    if-nez v1, :cond_12

    .line 335
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;->this$0:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-static {v0, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->-$$Nest$mnotifyAllActivityPause(Lcom/mediatek/boostfwk/info/ActivityInfo;Landroid/content/Context;)V

    .line 338
    :cond_12
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;->this$0:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-static {v0, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->-$$Nest$mnotifyActivityPause(Lcom/mediatek/boostfwk/info/ActivityInfo;Landroid/content/Context;)V

    .line 339
    return-void
.end method

.method public whitelist onActivityResumed(Landroid/app/Activity;)V
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;

    .line 329
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityStateListener;->this$0:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-static {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->-$$Nest$fgetmActivityCount(Lcom/mediatek/boostfwk/info/ActivityInfo;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->-$$Nest$fputmActivityCount(Lcom/mediatek/boostfwk/info/ActivityInfo;I)V

    .line 330
    return-void
.end method

.method public whitelist onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "outState"    # Landroid/os/Bundle;

    .line 321
    return-void
.end method

.method public whitelist onActivityStarted(Landroid/app/Activity;)V
    .registers 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 325
    return-void
.end method

.method public whitelist onActivityStopped(Landroid/app/Activity;)V
    .registers 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 343
    return-void
.end method
