.class public interface abstract Lcom/android/server/pm/ITnPackageManagerServiceEx;
.super Ljava/lang/Object;
.source "ITnPackageManagerServiceEx.java"


# virtual methods
.method public abstract getNotificationAllowedList()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPowerSaveWhitelist()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract initPreload()V
.end method

.method public abstract isInclude(Ljava/io/File;)Z
.end method

.method public abstract mergeRemovableSystemAppList(Ljava/util/Set;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onPackagedChangedForXts(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract preloadRRO()V
.end method

.method public abstract scanOemAppDirLI(IILcom/android/internal/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
.end method

.method public abstract systemReady()V
.end method
