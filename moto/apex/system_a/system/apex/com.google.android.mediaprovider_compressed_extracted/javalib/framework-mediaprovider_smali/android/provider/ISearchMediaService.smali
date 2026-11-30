.class public interface abstract Landroid/provider/ISearchMediaService;
.super Ljava/lang/Object;
.source "ISearchMediaService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/ISearchMediaService$Stub;,
        Landroid/provider/ISearchMediaService$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.provider.ISearchMediaService"


# virtual methods
.method public abstract blacklist cancelSearch(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist searchMedia(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/provider/ISearchMediaCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
