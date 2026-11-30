.class public Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;
.super Ljava/lang/Object;
.source "EthernetCallback.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "EthernetCallback"


# instance fields
.field private final mReceiver:Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;->mReceiver:Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .registers 3

    .line 50
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;->mReceiver:Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;

    if-eqz p0, :cond_c

    .line 51
    new-instance v0, Landroid/net/EthernetNetworkManagementException;

    invoke-direct {v0, p1}, Landroid/net/EthernetNetworkManagementException;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;->onError(Landroid/net/EthernetNetworkManagementException;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    :cond_c
    return-void

    :catch_d
    move-exception p0

    .line 54
    sget-object p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;->TAG:Ljava/lang/String;

    const-string v0, "Failed to report error to OutcomeReceiver"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onResult(Ljava/lang/String;)V
    .registers 3

    .line 39
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;->mReceiver:Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;

    if-eqz p0, :cond_7

    .line 40
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;->onResult(Ljava/lang/String;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    :cond_7
    return-void

    :catch_8
    move-exception p0

    .line 43
    sget-object p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetCallback;->TAG:Ljava/lang/String;

    const-string v0, "Failed to report error to OutcomeReceiver"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
