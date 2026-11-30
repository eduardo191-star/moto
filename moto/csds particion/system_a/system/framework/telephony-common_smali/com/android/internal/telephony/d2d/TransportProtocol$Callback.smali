.class public interface abstract Lcom/android/internal/telephony/d2d/TransportProtocol$Callback;
.super Ljava/lang/Object;
.source "TransportProtocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/d2d/TransportProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract blacklist onMessagesReceived(Ljava/util/Set;)V
    .param p1    # Ljava/util/Set;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/internal/telephony/d2d/Communicator$Message;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract blacklist onNegotiationFailed(Lcom/android/internal/telephony/d2d/TransportProtocol;)V
    .param p1    # Lcom/android/internal/telephony/d2d/TransportProtocol;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract blacklist onNegotiationSuccess(Lcom/android/internal/telephony/d2d/TransportProtocol;)V
    .param p1    # Lcom/android/internal/telephony/d2d/TransportProtocol;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method
