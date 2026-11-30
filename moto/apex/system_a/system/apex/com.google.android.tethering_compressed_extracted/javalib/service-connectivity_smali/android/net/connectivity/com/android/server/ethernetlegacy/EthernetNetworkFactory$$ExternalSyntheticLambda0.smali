.class public final synthetic Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda0;->f$0:Z

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$$ExternalSyntheticLambda0;->f$0:Z

    check-cast p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory;->$r8$lambda$oEmuuF-s5IhdOHMCUpcPWiYrvck(ZLandroid/net/connectivity/com/android/server/ethernetlegacy/EthernetNetworkFactory$NetworkInterfaceState;)Z

    move-result p0

    return p0
.end method
