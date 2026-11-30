.class public interface abstract Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
.super Ljava/lang/Object;
.source "IServiceManager.java"

# interfaces
.implements Landroid/os/IHwInterface;


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 34
    :cond_4
    const-string v1, "android.hidl.manager@1.0::IServiceManager"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 36
    instance-of v3, v2, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    if-eqz v3, :cond_13

    .line 37
    check-cast v2, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    return-object v2

    .line 40
    :cond_13
    new-instance v2, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager$Proxy;

    invoke-direct {v2, p0}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 43
    :try_start_18
    invoke-interface {v2}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :cond_21
    if-ge v4, v3, :cond_32

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    .line 44
    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_2f} :catch_32

    if-eqz v5, :cond_21

    return-object v2

    :catch_32
    :cond_32
    return-object v0
.end method

.method public static getService()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    .registers 1

    .line 100
    const-string v0, "default"

    invoke-static {v0}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getService(Ljava/lang/String;)Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object v0

    return-object v0
.end method

.method public static getService(Ljava/lang/String;)Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    .registers 2

    .line 90
    const-string v0, "android.hidl.manager@1.0::IServiceManager"

    invoke-static {v0, p0}, Landroid/os/HwBinder;->getService(Ljava/lang/String;Ljava/lang/String;)Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract getTransport(Ljava/lang/String;Ljava/lang/String;)B
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
.end method

.method public abstract linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
.end method

.method public abstract registerForNotifications(Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;)Z
.end method
