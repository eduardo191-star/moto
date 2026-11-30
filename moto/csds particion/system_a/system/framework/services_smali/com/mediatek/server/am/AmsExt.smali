.class public Lcom/mediatek/server/am/AmsExt;
.super Ljava/lang/Object;
.source "AmsExt.java"


# static fields
.field public static final COLLECT_PSS_FG_MSG:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public IsBuildInApp()Z
    .registers 2

    .line 116
    const/4 v0, 0x1

    return v0
.end method

.method public addDuraSpeedService()V
    .registers 1

    .line 72
    return-void
.end method

.method public addToSuppressRestartList(Ljava/lang/String;)V
    .registers 2
    .param p1, "packageName"    # Ljava/lang/String;

    .line 81
    return-void
.end method

.method public amsAalDump(Ljava/io/PrintWriter;[Ljava/lang/String;I)I
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;
    .param p3, "opti"    # I

    .line 67
    return p3
.end method

.method public checkAutoBootPermission(Landroid/content/Context;Ljava/lang/String;ILjava/util/ArrayList;I)Z
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "userId"    # I
    .param p5, "callingPid"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;I)Z"
        }
    .end annotation

    .line 121
    .local p4, "runningProcess":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    const/4 v0, 0x1

    return v0
.end method

.method public enableAmsLog(Ljava/io/PrintWriter;[Ljava/lang/String;ILjava/util/ArrayList;)V
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;
    .param p3, "opti"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "[",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;)V"
        }
    .end annotation

    .line 95
    .local p4, "lruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    return-void
.end method

.method public enableAmsLog(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;)V"
        }
    .end annotation

    .line 88
    .local p1, "lruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    return-void
.end method

.method public enableMtkAmsLog()V
    .registers 1

    .line 57
    return-void
.end method

.method public enableProcessMainThreadLooperLog(Ljava/io/PrintWriter;[Ljava/lang/String;ILjava/util/ArrayList;)V
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;
    .param p3, "opti"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "[",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;)V"
        }
    .end annotation

    .line 102
    .local p4, "lruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    return-void
.end method

.method public notRemoveAlarm(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 82
    const/4 v0, 0x0

    return v0
.end method

.method public onActivityStateChanged(Lcom/android/server/wm/ActivityRecord;Z)V
    .registers 3
    .param p1, "resumedActivity"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "onTop"    # Z

    .line 63
    return-void
.end method

.method public onAddErrorToDropBox(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4
    .param p1, "dropboxTag"    # Ljava/lang/String;
    .param p2, "info"    # Ljava/lang/String;
    .param p3, "pid"    # I

    .line 56
    return-void
.end method

.method public onAfterActivityResumed(Lcom/android/server/wm/ActivityRecord;)V
    .registers 2
    .param p1, "resumedActivity"    # Lcom/android/server/wm/ActivityRecord;

    .line 62
    return-void
.end method

.method public onAppProcessDied(Landroid/content/Context;Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ApplicationInfo;ILjava/util/ArrayList;Ljava/lang/String;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p3, "appInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p4, "userId"    # I
    .param p6, "reason"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/server/am/ProcessRecord;",
            "Landroid/content/pm/ApplicationInfo;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 128
    .local p5, "lruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    return-void
.end method

.method public onBeforeActivitySwitch(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;ZIZZZ)V
    .registers 8
    .param p1, "lastResumedActivity"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "nextResumedActivity"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "pausing"    # Z
    .param p4, "nextResumedActivityType"    # I
    .param p5, "isKeyguardShowing"    # Z
    .param p6, "hasLaunched"    # Z
    .param p7, "hasAttachedToProcess"    # Z

    .line 61
    return-void
.end method

.method public onBeforeStartProcessForStaticReceiver(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 79
    const/4 v0, 0x0

    return v0
.end method

.method public onEndOfActivityIdle(Landroid/content/Context;Lcom/android/server/wm/ActivityRecord;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "activityRecord"    # Lcom/android/server/wm/ActivityRecord;

    .line 70
    return-void
.end method

.method public onNotifyAppCrash(IILjava/lang/String;)V
    .registers 4
    .param p1, "pid"    # I
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;

    .line 69
    return-void
.end method

.method public onNotifyAppTTId(Ljava/lang/String;II)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "TTidtime"    # I
    .param p3, "launchState"    # I

    .line 133
    return-void
.end method

.method public onReadyToStartComponent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "suppressReason"    # Ljava/lang/String;
    .param p4, "className"    # Ljava/lang/String;

    .line 76
    const/4 v0, 0x0

    return-object v0
.end method

.method public onStartProcess(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1, "hostingType"    # Ljava/lang/String;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 68
    return-void
.end method

.method public onSystemReady(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 58
    return-void
.end method

.method public onUpdateSleep(ZZ)V
    .registers 3
    .param p1, "wasSleeping"    # Z
    .param p2, "isSleepingAfterUpdate"    # Z

    .line 64
    return-void
.end method

.method public onWakefulnessChanged(I)V
    .registers 2
    .param p1, "wakefulness"    # I

    .line 71
    return-void
.end method

.method public preLaunchApplication(Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;I)Z
    .registers 6
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "startFlags"    # I

    .line 109
    const/4 v0, 0x0

    return v0
.end method

.method public setAalEnabled(Z)V
    .registers 2
    .param p1, "enabled"    # Z

    .line 66
    return-void
.end method

.method public setAalMode(I)V
    .registers 2
    .param p1, "mode"    # I

    .line 65
    return-void
.end method

.method public startDuraSpeedService(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 73
    return-void
.end method
