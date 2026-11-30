.class public abstract Lcom/android/wifi/x/android/net/IIpMemoryStore$Stub;
.super Landroid/os/Binder;
.source "IIpMemoryStore.java"

# interfaces
.implements Lcom/android/wifi/x/android/net/IIpMemoryStore;


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/net/IIpMemoryStore;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 88
    :cond_4
    sget-object v0, Lcom/android/wifi/x/android/net/IIpMemoryStore;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 89
    instance-of v1, v0, Lcom/android/wifi/x/android/net/IIpMemoryStore;

    if-eqz v1, :cond_13

    .line 90
    check-cast v0, Lcom/android/wifi/x/android/net/IIpMemoryStore;

    return-object v0

    .line 92
    :cond_13
    new-instance v0, Lcom/android/wifi/x/android/net/IIpMemoryStore$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/android/net/IIpMemoryStore$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
