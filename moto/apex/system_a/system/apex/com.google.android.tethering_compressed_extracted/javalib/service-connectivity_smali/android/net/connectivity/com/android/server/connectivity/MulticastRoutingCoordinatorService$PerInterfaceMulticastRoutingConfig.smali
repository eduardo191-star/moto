.class final Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;
.super Ljava/lang/Object;
.source "MulticastRoutingCoordinatorService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PerInterfaceMulticastRoutingConfig"
.end annotation


# instance fields
.field public oifConfigs:Ljava/util/Map;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;->oifConfigs:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$PerInterfaceMulticastRoutingConfig;-><init>()V

    return-void
.end method
