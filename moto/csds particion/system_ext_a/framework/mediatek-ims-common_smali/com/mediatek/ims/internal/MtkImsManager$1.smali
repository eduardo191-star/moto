.class Lcom/mediatek/ims/internal/MtkImsManager$1;
.super Lcom/android/ims/internal/IImsRegistrationListener$Stub;
.source "MtkImsManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/ims/internal/MtkImsManager;->hookProprietaryImsListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/ims/internal/MtkImsManager;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/ims/internal/MtkImsManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/ims/internal/MtkImsManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1913
    iput-object p1, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-direct {p0}, Lcom/android/ims/internal/IImsRegistrationListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist registrationAssociatedUriChanged([Landroid/net/Uri;)V
    .registers 2
    .param p1, "uris"    # [Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2002
    return-void
.end method

.method public blacklist registrationChangeFailed(ILandroid/telephony/ims/ImsReasonInfo;)V
    .registers 3
    .param p1, "targetAccessTech"    # I
    .param p2, "imsReasonInfo"    # Landroid/telephony/ims/ImsReasonInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2008
    return-void
.end method

.method public blacklist registrationConnected()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1917
    return-void
.end method

.method public blacklist registrationConnectedWithRadioTech(I)V
    .registers 6
    .param p1, "imsRadioTech"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1929
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registrationConnectedWithRadioTech :: imsRadioTech="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$mlog(Lcom/mediatek/ims/internal/MtkImsManager;Ljava/lang/String;)V

    .line 1932
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0

    .line 1933
    :try_start_1f
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_29
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 1934
    .local v2, "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v3, v2, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v3, :cond_3f

    .line 1935
    move-object v3, v2

    check-cast v3, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 1936
    invoke-virtual {v3, p1}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onImsConnected(I)V

    .line 1938
    .end local v2    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_3f
    goto :goto_29

    .line 1939
    :cond_40
    monitor-exit v0

    .line 1940
    return-void

    .line 1939
    :catchall_42
    move-exception v1

    monitor-exit v0
    :try_end_44
    .catchall {:try_start_1f .. :try_end_44} :catchall_42

    throw v1
.end method

.method public blacklist registrationDisconnected(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 6
    .param p1, "imsReasonInfo"    # Landroid/telephony/ims/ImsReasonInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1952
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0

    .line 1953
    :try_start_7
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 1954
    .local v2, "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v3, v2, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v3, :cond_27

    .line 1955
    move-object v3, v2

    check-cast v3, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 1956
    invoke-virtual {v3, p1}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onImsDisconnected(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1958
    .end local v2    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_27
    goto :goto_11

    .line 1959
    :cond_28
    monitor-exit v0

    .line 1960
    return-void

    .line 1959
    :catchall_2a
    move-exception v1

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_7 .. :try_end_2c} :catchall_2a

    throw v1
.end method

.method public blacklist registrationFeatureCapabilityChanged(I[I[I)V
    .registers 9
    .param p1, "serviceClass"    # I
    .param p2, "enabledFeatures"    # [I
    .param p3, "disabledFeatures"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1981
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    .line 1982
    invoke-static {v0, p2}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$mconvertCapabilities(Lcom/mediatek/ims/internal/MtkImsManager;[I)Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;

    move-result-object v0

    .line 1983
    .local v0, "capabilities":Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "registrationFeatureCapabilityChanged :: enabledFeatures="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$mlog(Lcom/mediatek/ims/internal/MtkImsManager;Ljava/lang/String;)V

    .line 1985
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v1

    monitor-enter v1

    .line 1986
    :try_start_25
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v2}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_46

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 1987
    .local v3, "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v4, v3, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v4, :cond_45

    .line 1988
    move-object v4, v3

    check-cast v4, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 1989
    invoke-virtual {v4, v0}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onCapabilitiesStatusChanged(Landroid/telephony/ims/feature/ImsFeature$Capabilities;)V

    .line 1991
    .end local v3    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_45
    goto :goto_2f

    .line 1992
    :cond_46
    monitor-exit v1

    .line 1993
    return-void

    .line 1992
    :catchall_48
    move-exception v2

    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_25 .. :try_end_4a} :catchall_48

    throw v2
.end method

.method public blacklist registrationProgressing()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1922
    return-void
.end method

.method public blacklist registrationProgressingWithRadioTech(I)V
    .registers 2
    .param p1, "imsRadioTech"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1946
    return-void
.end method

.method public blacklist registrationResumed()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1965
    return-void
.end method

.method public blacklist registrationServiceCapabilityChanged(II)V
    .registers 4
    .param p1, "serviceClass"    # I
    .param p2, "event"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1975
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$1;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-virtual {v0, p2}, Lcom/mediatek/ims/internal/MtkImsManager;->notifyRegServiceCapabilityChangedEvent(I)V

    .line 1976
    return-void
.end method

.method public blacklist registrationSuspended()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1970
    return-void
.end method

.method public blacklist voiceMessageCountUpdate(I)V
    .registers 2
    .param p1, "count"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1997
    return-void
.end method
