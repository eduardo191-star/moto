.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/android/util/IndentingPrintWriter;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/android/util/IndentingPrintWriter;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/android/util/IndentingPrintWriter;

    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda3;->f$1:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/android/util/IndentingPrintWriter;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda3;->f$1:Z

    check-cast p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->$r8$lambda$UUN-lldEilX2Gnno1eyoUswz4HU(Landroid/net/connectivity/android/util/IndentingPrintWriter;ZLandroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V

    return-void
.end method
