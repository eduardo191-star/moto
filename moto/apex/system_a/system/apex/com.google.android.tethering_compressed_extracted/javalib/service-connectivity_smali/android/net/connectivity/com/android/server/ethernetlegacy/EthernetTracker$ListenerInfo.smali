.class Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$ListenerInfo;
.super Ljava/lang/Object;
.source "EthernetTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ListenerInfo"
.end annotation


# instance fields
.field canUseRestrictedNetworks:Z


# direct methods
.method constructor <init>(Z)V
    .registers 2

    .line 769
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 770
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$ListenerInfo;->canUseRestrictedNetworks:Z

    return-void
.end method
