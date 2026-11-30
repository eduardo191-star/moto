.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda11;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$$ExternalSyntheticLambda11;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->$r8$lambda$zoOIaB2A4eYlavNX48KGVKF-4bA(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;)V

    return-void
.end method
