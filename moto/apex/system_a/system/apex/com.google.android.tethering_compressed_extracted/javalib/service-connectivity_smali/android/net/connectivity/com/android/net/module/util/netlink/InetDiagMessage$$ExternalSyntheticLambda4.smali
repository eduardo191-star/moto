.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/net/InetAddress;

.field public final synthetic f$1:Ljava/util/Set;

.field public final synthetic f$2:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/net/InetAddress;Ljava/util/Set;Ljava/util/Set;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda4;->f$0:Ljava/net/InetAddress;

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda4;->f$1:Ljava/util/Set;

    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda4;->f$2:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda4;->f$0:Ljava/net/InetAddress;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda4;->f$1:Ljava/util/Set;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda4;->f$2:Ljava/util/Set;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    invoke-static {v0, v1, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->$r8$lambda$QbSyyPYexCRMOJ-b9nNCJ5bFzpY(Ljava/net/InetAddress;Ljava/util/Set;Ljava/util/Set;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z

    move-result p0

    return p0
.end method
