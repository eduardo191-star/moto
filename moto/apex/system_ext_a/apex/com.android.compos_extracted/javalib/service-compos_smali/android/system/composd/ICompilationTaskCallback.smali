.class public interface abstract Landroid/system/composd/ICompilationTaskCallback;
.super Ljava/lang/Object;
.source "ICompilationTaskCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/composd/ICompilationTaskCallback$FailureReason;,
        Landroid/system/composd/ICompilationTaskCallback$Stub;,
        Landroid/system/composd/ICompilationTaskCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "android.system.composd.ICompilationTaskCallback"


# virtual methods
.method public abstract onFailure(BLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onSuccess()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
