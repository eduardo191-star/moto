.class public final synthetic Landroid/net/connectivity/android/net/IpMemoryStore$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Consumer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/android/net/IpMemoryStore$$ExternalSyntheticLambda1;->f$0:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/android/net/IpMemoryStore$$ExternalSyntheticLambda1;->f$0:Ljava/util/function/Consumer;

    check-cast p1, Landroid/net/connectivity/android/net/IIpMemoryStore;

    check-cast p2, Ljava/lang/Throwable;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/android/net/IpMemoryStore;->$r8$lambda$Nb4PryXWJaWAAK9c9lu7WkGUyLQ(Ljava/util/function/Consumer;Landroid/net/connectivity/android/net/IIpMemoryStore;Ljava/lang/Throwable;)Landroid/net/connectivity/android/net/IIpMemoryStore;

    move-result-object p0

    return-object p0
.end method
