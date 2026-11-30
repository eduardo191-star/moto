.class public interface abstract Lcom/android/server/pm/ITnPackageManagerInner;
.super Ljava/lang/Object;
.source "ITnPackageManagerInner.java"


# virtual methods
.method public abstract deletePackageVersioned(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;II)V
.end method

.method public abstract getHandler()Landroid/os/Handler;
.end method

.method public abstract getInitAppsHelper()Lcom/android/server/pm/InitAppsHelper;
.end method

.method public abstract getInjector()Lcom/android/server/pm/PackageManagerServiceInjector;
.end method

.method public abstract getTnServiceEx()Lcom/android/server/pm/ITnPackageManagerServiceEx;
.end method

.method public abstract setPackageRemovable(Ljava/lang/String;)V
.end method
