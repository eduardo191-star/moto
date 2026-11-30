.class public interface abstract Lcom/android/server/thread/openthread/INsdPublisher;
.super Ljava/lang/Object;
.source "INsdPublisher.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/openthread/INsdPublisher$Stub;
    }
.end annotation


# virtual methods
.method public abstract discoverService(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdDiscoverServiceCallback;I)V
.end method

.method public abstract registerHost(Ljava/lang/String;Ljava/util/List;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
.end method

.method public abstract registerService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/util/List;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
.end method

.method public abstract reset()V
.end method

.method public abstract resolveHost(Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveHostCallback;I)V
.end method

.method public abstract resolveService(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V
.end method

.method public abstract stopHostResolution(I)V
.end method

.method public abstract stopServiceDiscovery(I)V
.end method

.method public abstract stopServiceResolution(I)V
.end method

.method public abstract unregister(Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
.end method
