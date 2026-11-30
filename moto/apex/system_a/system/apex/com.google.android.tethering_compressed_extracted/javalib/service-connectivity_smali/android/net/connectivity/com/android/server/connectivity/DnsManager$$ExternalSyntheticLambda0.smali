.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/DnsManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/LinkProperties;


# direct methods
.method public synthetic constructor <init>(Landroid/net/LinkProperties;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$$ExternalSyntheticLambda0;->f$0:Landroid/net/LinkProperties;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$$ExternalSyntheticLambda0;->f$0:Landroid/net/LinkProperties;

    check-cast p1, Ljava/net/InetAddress;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/DnsManager;->$r8$lambda$uiEmHhRW-PHJ2sqkVkXThZmuwXE(Landroid/net/LinkProperties;Ljava/net/InetAddress;)Z

    move-result p0

    return p0
.end method
