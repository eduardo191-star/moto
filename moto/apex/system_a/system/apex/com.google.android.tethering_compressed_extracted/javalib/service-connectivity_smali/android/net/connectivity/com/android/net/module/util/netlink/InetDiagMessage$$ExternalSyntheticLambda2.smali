.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Integer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Integer;

    check-cast p1, Landroid/util/Range;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->$r8$lambda$usXvecBWJSJWs0pmCUthrF3_K2M(Ljava/lang/Integer;Landroid/util/Range;)Z

    move-result p0

    return p0
.end method
