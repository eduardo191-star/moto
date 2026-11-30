.class public interface abstract Lcom/android/server/thread/openthread/IOtDaemon;
.super Ljava/lang/Object;
.source "IOtDaemon.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/openthread/IOtDaemon$Stub;
    }
.end annotation


# virtual methods
.method public abstract activateEphemeralKeyMode(JLcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract deactivateEphemeralKeyMode(Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract getChannelMasks(Lcom/android/server/thread/openthread/IChannelMasksReceiver;)V
.end method

.method public abstract initialize(ZLcom/android/server/thread/openthread/OtDaemonConfiguration;Landroid/os/ParcelFileDescriptor;Lcom/android/server/thread/openthread/INsdPublisher;Lcom/android/server/thread/openthread/MeshcopTxtAttributes;Ljava/lang/String;ZLcom/android/server/thread/openthread/IOtDaemonCallback;)V
.end method

.method public abstract join([BZLcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract leave(ZLcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract registerStateCallback(Lcom/android/server/thread/openthread/IOtDaemonCallback;J)V
.end method

.method public abstract runOtCtlCommand(Ljava/lang/String;ZLcom/android/server/thread/openthread/IOtOutputReceiver;)V
.end method

.method public abstract scheduleMigration([BLcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract setChannelMaxPowers([Landroid/net/connectivity/android/net/thread/ChannelMaxPower;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract setConfiguration(Lcom/android/server/thread/openthread/OtDaemonConfiguration;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract setCountryCode(Ljava/lang/String;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract setInfraLinkDnsServers(Ljava/util/List;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract setInfraLinkInterfaceName(Ljava/lang/String;Landroid/os/ParcelFileDescriptor;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract setInfraLinkNat64Prefix(Ljava/lang/String;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract setNat64Cidr(Ljava/lang/String;Lcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract setThreadEnabled(ZLcom/android/server/thread/openthread/IOtStatusReceiver;)V
.end method

.method public abstract terminate()V
.end method
