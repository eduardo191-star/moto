.class interface abstract Lcom/android/wifi/x/android/net/NetworkFactoryShim;
.super Ljava/lang/Object;
.source "NetworkFactoryShim.java"


# virtual methods
.method public abstract dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
.end method

.method public abstract getProvider()Landroid/net/NetworkProvider;
.end method

.method public abstract getRequestCount()I
.end method

.method public abstract obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;
.end method

.method public abstract reevaluateAllRequests()V
.end method

.method public abstract register(Ljava/lang/String;)V
.end method

.method public abstract releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V
.end method

.method public abstract setCapabilityFilter(Landroid/net/NetworkCapabilities;)V
.end method

.method public abstract setScoreFilter(I)V
.end method
