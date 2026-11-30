.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/net/module/util/IBpfMap;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda17;->f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iput p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda17;->f$1:I

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda17;->f$2:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda17;->f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda17;->f$1:I

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda17;->f$2:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    check-cast p1, Landroid/net/connectivity/com/android/server/net/StatsMapKey;

    check-cast p2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;

    invoke-static {v0, v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->$r8$lambda$JPopi3v_rvclMMxqC3BC3Qu2rws(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/com/android/server/net/StatsMapKey;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)V

    return-void
.end method
