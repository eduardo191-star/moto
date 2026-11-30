.class Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MdnsEvent"
.end annotation


# instance fields
.field final mClientRequestId:I

.field final mIsServiceFromCache:Z

.field final mMdnsServiceInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

.field final mServiceRemovedReason:I


# direct methods
.method constructor <init>(I)V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 866
    invoke-direct {p0, p1, v0, v1}, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;-><init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V

    return-void
.end method

.method constructor <init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;)V
    .registers 4

    const/4 v0, 0x0

    .line 870
    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;-><init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V

    return-void
.end method

.method constructor <init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V
    .registers 5

    const/4 v0, 0x0

    .line 880
    invoke-direct {p0, p1, p2, v0, p3}, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;-><init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;ZI)V

    return-void
.end method

.method constructor <init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V
    .registers 5

    const/4 v0, 0x0

    .line 875
    invoke-direct {p0, p1, p2, p3, v0}, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;-><init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;ZI)V

    return-void
.end method

.method constructor <init>(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;ZI)V
    .registers 5

    .line 885
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 886
    iput p1, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mClientRequestId:I

    .line 887
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mMdnsServiceInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    .line 888
    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mIsServiceFromCache:Z

    .line 889
    iput p4, p0, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mServiceRemovedReason:I

    return-void
.end method
