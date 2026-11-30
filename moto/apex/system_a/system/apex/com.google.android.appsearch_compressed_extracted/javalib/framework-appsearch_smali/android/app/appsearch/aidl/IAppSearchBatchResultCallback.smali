.class public interface abstract Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback$Stub;,
        Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.app.appsearch.aidl.IAppSearchBatchResultCallback"


# virtual methods
.method public abstract blacklist onResult(Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onSystemError(Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
