.class public Landroid/app/IActivityObserver$Default;
.super Ljava/lang/Object;
.source "IActivityObserver.java"

# interfaces
.implements Landroid/app/IActivityObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/IActivityObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 20
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist onActivityStateChange(ILandroid/content/Intent;Landroid/app/ActivityManager$RunningTaskInfo;I)V
    .registers 5
    .param p1, "activityId"    # I
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "taskInfo"    # Landroid/app/ActivityManager$RunningTaskInfo;
    .param p4, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 17
    return-void
.end method

.method public blacklist onTopResumedActivityChange(Landroid/content/Intent;Landroid/app/ActivityManager$RunningTaskInfo;Z)V
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "taskInfo"    # Landroid/app/ActivityManager$RunningTaskInfo;
    .param p3, "isTop"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 14
    return-void
.end method
