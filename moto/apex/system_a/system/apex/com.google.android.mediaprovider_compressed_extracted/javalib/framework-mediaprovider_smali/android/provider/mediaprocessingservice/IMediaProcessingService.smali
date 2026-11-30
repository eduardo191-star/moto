.class public interface abstract Landroid/provider/mediaprocessingservice/IMediaProcessingService;
.super Ljava/lang/Object;
.source "IMediaProcessingService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/mediaprocessingservice/IMediaProcessingService$_Parcel;,
        Landroid/provider/mediaprocessingservice/IMediaProcessingService$Stub;,
        Landroid/provider/mediaprocessingservice/IMediaProcessingService$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.provider.mediaprocessingservice.IMediaProcessingService"


# virtual methods
.method public abstract blacklist getEmbeddingVectorForSearchText(Ljava/lang/String;Landroid/provider/mediaprocessingservice/IQueryProcessingCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist getProcessingLimit()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist getProcessingRequestedPerMediaType()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist processMedia(Ljava/util/List;Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/MediaProcessingRequest;",
            ">;",
            "Landroid/provider/mediaprocessingservice/IMediaProcessingCallback;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
