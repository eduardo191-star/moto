.class abstract Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;
.super Ljava/lang/Object;
.source "NsdService.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "MdnsListener"
.end annotation


# instance fields
.field protected final mClientRequestId:I

.field protected final mListenedServiceType:Ljava/lang/String;

.field protected final mTransactionId:I


# direct methods
.method constructor <init>(IILjava/lang/String;)V
    .registers 4

    .line 329
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 330
    iput p1, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mClientRequestId:I

    .line 331
    iput p2, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mTransactionId:I

    .line 332
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mListenedServiceType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getListenedServiceType()Ljava/lang/String;
    .registers 1

    .line 337
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;->mListenedServiceType:Ljava/lang/String;

    return-object p0
.end method

.method public onDiscoveryQuerySent(Ljava/util/List;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public onFailedToParseMdnsResponse(II)V
    .registers 3

    .line 0
    return-void
.end method

.method public onServiceFound(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V
    .registers 3

    .line 0
    return-void
.end method

.method public onServiceNameDiscovered(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V
    .registers 3

    .line 0
    return-void
.end method

.method public onServiceNameRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public onServiceRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public onServiceUpdated(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;)V
    .registers 2

    .line 0
    return-void
.end method

.method onUnregistered()V
    .registers 1

    .line 0
    return-void
.end method
