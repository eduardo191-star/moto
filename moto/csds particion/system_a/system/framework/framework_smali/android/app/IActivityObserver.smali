.class public interface abstract Landroid/app/IActivityObserver;
.super Ljava/lang/Object;
.source "IActivityObserver.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/IActivityObserver$Stub;,
        Landroid/app/IActivityObserver$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.app.IActivityObserver"


# virtual methods
.method public abstract blacklist onActivityStateChange(ILandroid/content/Intent;Landroid/app/ActivityManager$RunningTaskInfo;I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onTopResumedActivityChange(Landroid/content/Intent;Landroid/app/ActivityManager$RunningTaskInfo;Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
