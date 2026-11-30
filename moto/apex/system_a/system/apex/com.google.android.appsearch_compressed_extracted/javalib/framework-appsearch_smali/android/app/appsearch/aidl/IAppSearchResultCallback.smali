.class public interface abstract Landroid/app/appsearch/aidl/IAppSearchResultCallback;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/appsearch/aidl/IAppSearchResultCallback$Stub;,
        Landroid/app/appsearch/aidl/IAppSearchResultCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.app.appsearch.aidl.IAppSearchResultCallback"


# virtual methods
.method public abstract blacklist onResult(Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onResultV2(Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
