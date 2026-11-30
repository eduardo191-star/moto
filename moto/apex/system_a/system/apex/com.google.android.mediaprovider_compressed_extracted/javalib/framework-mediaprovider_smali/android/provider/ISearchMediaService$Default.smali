.class public Landroid/provider/ISearchMediaService$Default;
.super Ljava/lang/Object;
.source "ISearchMediaService.java"

# interfaces
.implements Landroid/provider/ISearchMediaService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/ISearchMediaService;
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

    .line 66
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist cancelSearch(Ljava/lang/String;)V
    .registers 2
    .param p1, "searchId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 63
    return-void
.end method

.method public blacklist searchMedia(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/provider/ISearchMediaCallback;)V
    .registers 5
    .param p1, "searchText"    # Ljava/lang/String;
    .param p2, "searchId"    # Ljava/lang/String;
    .param p3, "searchParams"    # Landroid/os/Bundle;
    .param p4, "callback"    # Landroid/provider/ISearchMediaCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 53
    return-void
.end method
