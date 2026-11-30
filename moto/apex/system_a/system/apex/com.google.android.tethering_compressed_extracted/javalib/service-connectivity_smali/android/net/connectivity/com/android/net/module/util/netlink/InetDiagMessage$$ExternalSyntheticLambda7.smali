.class public final synthetic Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Predicate;

.field public final synthetic f$1:Ljava/io/FileDescriptor;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Predicate;Ljava/io/FileDescriptor;ILjava/util/concurrent/atomic/AtomicInteger;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;->f$0:Ljava/util/function/Predicate;

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;->f$1:Ljava/io/FileDescriptor;

    iput p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;->f$2:I

    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;->f$3:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;->f$0:Ljava/util/function/Predicate;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;->f$1:Ljava/io/FileDescriptor;

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;->f$2:I

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage$$ExternalSyntheticLambda7;->f$3:Ljava/util/concurrent/atomic/AtomicInteger;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    invoke-static {v0, v1, v2, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->$r8$lambda$lD1dxxkbl-eWpPWeQ7UZiXSaHC8(Ljava/util/function/Predicate;Ljava/io/FileDescriptor;ILjava/util/concurrent/atomic/AtomicInteger;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V

    return-void
.end method
