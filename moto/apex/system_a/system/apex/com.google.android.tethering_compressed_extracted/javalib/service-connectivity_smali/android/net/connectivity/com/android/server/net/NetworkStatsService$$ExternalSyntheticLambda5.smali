.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda5;->f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda5;->f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    check-cast p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->$r8$lambda$lHXo3o-JQ5rowCtBuHZIndcR7ss(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V

    return-void
.end method
