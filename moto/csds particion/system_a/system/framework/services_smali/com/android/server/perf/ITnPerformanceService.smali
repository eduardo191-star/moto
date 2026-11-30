.class public interface abstract Lcom/android/server/perf/ITnPerformanceService;
.super Ljava/lang/Object;
.source "ITnPerformanceService.java"


# virtual methods
.method public abstract dumpRamboostInfo(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
.end method

.method public abstract getKeepAliveApps()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getNoKillCachePostBootDuration()J
.end method

.method public abstract getNoKillCacheUntilBootCompleted()Z
.end method

.method public abstract onCameraStateChanged(Ljava/lang/String;I)V
.end method

.method public abstract onSystemReady()V
.end method

.method public abstract onTopActivityChanged(Lcom/android/server/wm/ActivityRecord;ZLjava/lang/String;I)V
.end method

.method public abstract setWindowManager(Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;)V
.end method
