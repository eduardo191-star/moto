.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/net/InetAddress;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ljava/net/InetAddress;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda3;->f$0:Ljava/net/InetAddress;

    iput p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda3;->f$1:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda3;->f$0:Ljava/net/InetAddress;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda3;->f$1:I

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->$r8$lambda$DTR_N0ZPqmYNij4lNhgqLXez0do(Ljava/net/InetAddress;ILandroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z

    move-result p0

    return p0
.end method
