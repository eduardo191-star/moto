.class public Lcom/android/server/wifi/ClientModeImplMonitor;
.super Ljava/lang/Object;
.source "ClientModeImplMonitor.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeImplListener;


# instance fields
.field private final mListeners:Ljava/util/Set;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ClientModeImplMonitor;->mListeners:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public onCaptivePortalDetected(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 84
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImplMonitor;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeImplListener;

    .line 85
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ClientModeImplListener;->onCaptivePortalDetected(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public onConnectionEnd(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 77
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImplMonitor;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeImplListener;

    .line 78
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ClientModeImplListener;->onConnectionEnd(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public onConnectionStart(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 70
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImplMonitor;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeImplListener;

    .line 71
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ClientModeImplListener;->onConnectionStart(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public onInternetValidated(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 63
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImplMonitor;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeImplListener;

    .line 64
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ClientModeImplListener;->onInternetValidated(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public onL2Connected(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 48
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImplMonitor;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeImplListener;

    .line 49
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ClientModeImplListener;->onL2Connected(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public registerListener(Lcom/android/server/wifi/ClientModeImplListener;)V
    .registers 2

    .line 38
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImplMonitor;->mListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterListener(Lcom/android/server/wifi/ClientModeImplListener;)V
    .registers 2

    .line 43
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImplMonitor;->mListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method
