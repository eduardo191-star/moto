.class public Landroid/app/ActivityObserverWrapper;
.super Landroid/app/IActivityObserver$Stub;
.source "ActivityObserverWrapper.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Landroid/app/IActivityObserver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onActivityStateChange(ILandroid/content/Intent;Landroid/app/ActivityManager$RunningTaskInfo;I)V
    .registers 5
    .param p1, "activityId"    # I
    .param p2, "name"    # Landroid/content/Intent;
    .param p3, "taskInfo"    # Landroid/app/ActivityManager$RunningTaskInfo;
    .param p4, "state"    # I

    .line 18
    return-void
.end method

.method public blacklist onTopResumedActivityChange(Landroid/content/Intent;Landroid/app/ActivityManager$RunningTaskInfo;Z)V
    .registers 4
    .param p1, "name"    # Landroid/content/Intent;
    .param p2, "taskInfo"    # Landroid/app/ActivityManager$RunningTaskInfo;
    .param p3, "isTop"    # Z

    .line 14
    return-void
.end method
