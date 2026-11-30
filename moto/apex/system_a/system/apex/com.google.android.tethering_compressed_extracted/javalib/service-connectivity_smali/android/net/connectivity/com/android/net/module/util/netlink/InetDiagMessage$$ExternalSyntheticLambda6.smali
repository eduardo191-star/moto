.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Predicate;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda6;->f$0:Ljava/util/function/Predicate;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda6;->f$0:Ljava/util/function/Predicate;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->$r8$lambda$gzn4pxyeSpo9PS60SIi3Isqel6Q(Ljava/util/function/Predicate;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)Z

    move-result p0

    return p0
.end method
