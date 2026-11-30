.class public interface abstract Landroid/system/composd/IIsolatedCompilationService;
.super Ljava/lang/Object;
.source "IIsolatedCompilationService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/composd/IIsolatedCompilationService$ApexSource;,
        Landroid/system/composd/IIsolatedCompilationService$Stub;,
        Landroid/system/composd/IIsolatedCompilationService$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "android.system.composd.IIsolatedCompilationService"


# virtual methods
.method public abstract startStagedApexCompile(Landroid/system/composd/ICompilationTaskCallback;)Landroid/system/composd/ICompilationTask;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract startTestCompile(BLandroid/system/composd/ICompilationTaskCallback;)Landroid/system/composd/ICompilationTask;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
