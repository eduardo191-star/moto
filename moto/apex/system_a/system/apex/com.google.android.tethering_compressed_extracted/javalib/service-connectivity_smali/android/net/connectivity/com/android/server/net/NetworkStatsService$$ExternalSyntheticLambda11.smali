.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda11;->f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda11;->f$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    check-cast p2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->$r8$lambda$gNF-4viersV0MvHjI0RdBWfu8rc(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
