.class public abstract Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;
.super Lcom/android/internal/telephony/data/DataCallback;
.source "DataNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/data/DataNetwork;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "DataNetworkCallback"
.end annotation


# direct methods
.method public constructor blacklist <init>(Ljava/util/concurrent/Executor;)V
    .registers 2
    .param p1    # Ljava/util/concurrent/Executor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 852
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/DataCallback;-><init>(Ljava/util/concurrent/Executor;)V

    return-void
.end method


# virtual methods
.method public abstract blacklist onAttachFailed(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onConnected(Lcom/android/internal/telephony/data/DataNetwork;)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onDisconnected(Lcom/android/internal/telephony/data/DataNetwork;II)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onHandoverFailed(Lcom/android/internal/telephony/data/DataNetwork;IJI)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onHandoverSucceeded(Lcom/android/internal/telephony/data/DataNetwork;)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onLinkStatusChanged(Lcom/android/internal/telephony/data/DataNetwork;I)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onNetworkCapabilitiesChanged(Lcom/android/internal/telephony/data/DataNetwork;)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onPcoDataChanged(Lcom/android/internal/telephony/data/DataNetwork;)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onQosSessionsChanged(Ljava/util/List;)V
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/data/QosBearerSession;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract blacklist onRetryUnsatisfiedNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V
    .param p1    # Lcom/android/internal/telephony/data/TelephonyNetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onSetupDataFailed(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;IJ)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onSuspendedStateChanged(Lcom/android/internal/telephony/data/DataNetwork;Z)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onTrackNetworkUnwanted(Lcom/android/internal/telephony/data/DataNetwork;)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onValidationStatusChanged(Lcom/android/internal/telephony/data/DataNetwork;ILandroid/net/Uri;)V
    .param p1    # Lcom/android/internal/telephony/data/DataNetwork;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/net/Uri;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
.end method
