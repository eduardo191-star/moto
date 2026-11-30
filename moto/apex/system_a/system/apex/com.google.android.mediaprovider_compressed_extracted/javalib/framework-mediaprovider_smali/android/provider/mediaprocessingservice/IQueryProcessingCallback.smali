.class public interface abstract Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;
.super Ljava/lang/Object;
.source "IQueryProcessingCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Stub;,
        Landroid/provider/mediaprocessingservice/IQueryProcessingCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.provider.mediaprocessingservice.IQueryProcessingCallback"


# virtual methods
.method public abstract blacklist onError(Landroid/provider/mediaprocessingservice/ErrorMessage;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onResult(Landroid/provider/mediaprocessingservice/QueryProcessingResponse;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
