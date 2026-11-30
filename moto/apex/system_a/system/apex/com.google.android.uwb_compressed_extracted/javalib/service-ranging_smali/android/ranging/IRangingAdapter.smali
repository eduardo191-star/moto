.class public interface abstract Landroid/ranging/IRangingAdapter;
.super Ljava/lang/Object;
.source "IRangingAdapter.java"

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract addOobDevice(Landroid/ranging/SessionHandle;Landroid/ranging/oob/OobResponderRangingConfig;)V
.end method

.method public abstract addRawDevice(Landroid/ranging/SessionHandle;Landroid/ranging/raw/RawResponderRangingConfig;)V
.end method

.method public abstract deviceOobClosed(Landroid/ranging/oob/OobHandle;)V
.end method

.method public abstract deviceOobDisconnected(Landroid/ranging/oob/OobHandle;)V
.end method

.method public abstract deviceOobReconnected(Landroid/ranging/oob/OobHandle;)V
.end method

.method public abstract oobDataReceived(Landroid/ranging/oob/OobHandle;[B)V
.end method

.method public abstract reconfigureRangingInterval(Landroid/ranging/SessionHandle;I)V
.end method

.method public abstract registerCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V
.end method

.method public abstract registerOobSendDataListener(Landroid/ranging/oob/IOobSendDataListener;)V
.end method

.method public abstract removeDevice(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;)V
.end method

.method public abstract startRanging(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Landroid/ranging/RangingPreference;Landroid/ranging/IRangingCallbacks;)V
.end method

.method public abstract stopRanging(Landroid/ranging/SessionHandle;)V
.end method

.method public abstract unregisterCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V
.end method
