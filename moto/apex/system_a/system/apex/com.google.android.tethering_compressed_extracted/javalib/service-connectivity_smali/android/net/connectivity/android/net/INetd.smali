.class public interface abstract Landroid/net/connectivity/android/net/INetd;
.super Ljava/lang/Object;
.source "INetd.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/INetd$Stub;
    }
.end annotation


# virtual methods
.method public abstract bandwidthEnableDataSaver(Z)Z
.end method

.method public abstract bandwidthSetGlobalAlert(J)V
.end method

.method public abstract clatdStart(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract clatdStop(Ljava/lang/String;)V
.end method

.method public abstract firewallAddUidInterfaceRules(Ljava/lang/String;[I)V
.end method

.method public abstract firewallRemoveUidInterfaceRules([I)V
.end method

.method public abstract getFwmarkForNetwork(I)Landroid/net/connectivity/android/net/MarkMaskParcel;
.end method

.method public abstract idletimerAddInterface(Ljava/lang/String;ILjava/lang/String;)V
.end method

.method public abstract idletimerRemoveInterface(Ljava/lang/String;ILjava/lang/String;)V
.end method

.method public abstract interfaceAddAddress(Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract interfaceDelAddress(Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract interfaceGetCfg(Ljava/lang/String;)Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;
.end method

.method public abstract interfaceSetCfg(Landroid/net/connectivity/android/net/InterfaceConfigurationParcel;)V
.end method

.method public abstract interfaceSetEnableIPv6(Ljava/lang/String;Z)V
.end method

.method public abstract interfaceSetMtu(Ljava/lang/String;I)V
.end method

.method public abstract ipSecAddSecurityAssociation(IILjava/lang/String;Ljava/lang/String;IIIILjava/lang/String;[BILjava/lang/String;[BILjava/lang/String;[BIIIII)V
.end method

.method public abstract ipSecAddSecurityPolicy(IIILjava/lang/String;Ljava/lang/String;IIII)V
.end method

.method public abstract ipSecAddTunnelInterface(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V
.end method

.method public abstract ipSecAllocateSpi(ILjava/lang/String;Ljava/lang/String;I)I
.end method

.method public abstract ipSecApplyTransportModeTransform(Landroid/os/ParcelFileDescriptor;IILjava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract ipSecDeleteSecurityAssociation(ILjava/lang/String;Ljava/lang/String;IIII)V
.end method

.method public abstract ipSecDeleteSecurityPolicy(IIIIII)V
.end method

.method public abstract ipSecMigrate(Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;)V
.end method

.method public abstract ipSecRemoveTransportModeTransform(Landroid/os/ParcelFileDescriptor;)V
.end method

.method public abstract ipSecRemoveTunnelInterface(Ljava/lang/String;)V
.end method

.method public abstract ipSecSetEncapSocketOwner(Landroid/os/ParcelFileDescriptor;I)V
.end method

.method public abstract ipSecUpdateSecurityPolicy(IIILjava/lang/String;Ljava/lang/String;IIII)V
.end method

.method public abstract ipfwdAddInterfaceForward(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract ipfwdDisableForwarding(Ljava/lang/String;)V
.end method

.method public abstract ipfwdEnableForwarding(Ljava/lang/String;)V
.end method

.method public abstract ipfwdRemoveInterfaceForward(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract networkAddInterface(ILjava/lang/String;)V
.end method

.method public abstract networkAddLegacyRoute(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract networkAddRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V
.end method

.method public abstract networkAddUidRangesParcel(Landroid/net/connectivity/android/net/netd/aidl/NativeUidRangeConfig;)V
.end method

.method public abstract networkAllowBypassVpnOnNetwork(ZII)V
.end method

.method public abstract networkClearDefault()V
.end method

.method public abstract networkClearPermissionForUser([I)V
.end method

.method public abstract networkCreate(Landroid/net/connectivity/android/net/NativeNetworkConfig;)V
.end method

.method public abstract networkDestroy(I)V
.end method

.method public abstract networkRejectNonSecureVpn(Z[Landroid/net/connectivity/android/net/UidRangeParcel;)V
.end method

.method public abstract networkRemoveInterface(ILjava/lang/String;)V
.end method

.method public abstract networkRemoveRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V
.end method

.method public abstract networkRemoveUidRangesParcel(Landroid/net/connectivity/android/net/netd/aidl/NativeUidRangeConfig;)V
.end method

.method public abstract networkSetDefault(I)V
.end method

.method public abstract networkSetPermissionForNetwork(II)V
.end method

.method public abstract networkSetPermissionForUser(I[I)V
.end method

.method public abstract networkSetProtectAllow(I)V
.end method

.method public abstract networkSetProtectDeny(I)V
.end method

.method public abstract networkUpdateRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V
.end method

.method public abstract registerUnsolicitedEventListener(Landroid/net/connectivity/android/net/INetdUnsolicitedEventListener;)V
.end method

.method public abstract setNetworkAllowlist([Landroid/net/connectivity/android/net/netd/aidl/NativeUidRangeConfig;)V
.end method

.method public abstract setProcSysNet(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract setTcpRWmemorySize(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract socketDestroy([Landroid/net/connectivity/android/net/UidRangeParcel;[I)V
.end method

.method public abstract tetherAddForward(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract tetherGetStats()[Landroid/net/connectivity/android/net/TetherStatsParcel;
.end method

.method public abstract tetherRemoveForward(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract trafficSetNetPermForUids(I[I)V
.end method

.method public abstract wakeupAddInterface(Ljava/lang/String;Ljava/lang/String;II)V
.end method

.method public abstract wakeupDelInterface(Ljava/lang/String;Ljava/lang/String;II)V
.end method
