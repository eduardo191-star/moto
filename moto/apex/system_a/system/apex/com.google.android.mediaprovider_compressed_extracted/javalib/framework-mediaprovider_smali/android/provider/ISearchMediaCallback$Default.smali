.class public Landroid/provider/ISearchMediaCallback$Default;
.super Ljava/lang/Object;
.source "ISearchMediaCallback.java"

# interfaces
.implements Landroid/provider/ISearchMediaCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/ISearchMediaCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 60
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist onSearchResultsFailure(Landroid/provider/SearchMediaException;)V
    .registers 2
    .param p1, "searchMediaException"    # Landroid/provider/SearchMediaException;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 57
    return-void
.end method

.method public blacklist onSearchResultsSuccess(Landroid/provider/SearchMediaResultPage;)V
    .registers 2
    .param p1, "searchMediaResultPage"    # Landroid/provider/SearchMediaResultPage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    return-void
.end method
