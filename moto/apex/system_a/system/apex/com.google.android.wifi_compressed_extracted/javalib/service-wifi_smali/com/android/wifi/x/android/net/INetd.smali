.class public interface abstract Lcom/android/wifi/x/android/net/INetd;
.super Ljava/lang/Object;
.source "INetd.java"

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract interfaceClearAddrs(Ljava/lang/String;)V
.end method

.method public abstract interfaceGetCfg(Ljava/lang/String;)Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;
.end method

.method public abstract interfaceSetCfg(Lcom/android/wifi/x/android/net/InterfaceConfigurationParcel;)V
.end method

.method public abstract interfaceSetEnableIPv6(Ljava/lang/String;Z)V
.end method

.method public abstract networkAddInterface(ILjava/lang/String;)V
.end method

.method public abstract networkAddRoute(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract networkAddRouteParcel(ILcom/android/wifi/x/android/net/RouteInfoParcel;)V
.end method

.method public abstract networkRemoveInterface(ILjava/lang/String;)V
.end method

.method public abstract networkRemoveRoute(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract networkRemoveRouteParcel(ILcom/android/wifi/x/android/net/RouteInfoParcel;)V
.end method

.method public abstract registerUnsolicitedEventListener(Lcom/android/wifi/x/android/net/INetdUnsolicitedEventListener;)V
.end method
