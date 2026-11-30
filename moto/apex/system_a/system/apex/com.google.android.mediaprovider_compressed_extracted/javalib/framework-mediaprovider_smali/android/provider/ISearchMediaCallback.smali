.class public interface abstract Landroid/provider/ISearchMediaCallback;
.super Ljava/lang/Object;
.source "ISearchMediaCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/ISearchMediaCallback$Stub;,
        Landroid/provider/ISearchMediaCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.provider.ISearchMediaCallback"


# virtual methods
.method public abstract blacklist onSearchResultsFailure(Landroid/provider/SearchMediaException;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onSearchResultsSuccess(Landroid/provider/SearchMediaResultPage;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
