.class public interface abstract Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;
.super Ljava/lang/Object;
.source "IMediaProcessingCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/mediaprocessingservice/IMediaProcessingCallback$_Parcel;,
        Landroid/provider/mediaprocessingservice/IMediaProcessingCallback$Stub;,
        Landroid/provider/mediaprocessingservice/IMediaProcessingCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.provider.mediaprocessingservice.IMediaProcessingCallback"


# virtual methods
.method public abstract blacklist onError(Landroid/provider/mediaprocessingservice/ErrorMessage;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onResult(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/MediaProcessingResponse;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
