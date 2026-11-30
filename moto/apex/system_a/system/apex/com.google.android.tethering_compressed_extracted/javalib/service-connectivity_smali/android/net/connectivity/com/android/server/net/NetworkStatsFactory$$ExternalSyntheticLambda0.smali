.class public final synthetic Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Landroid/util/Pair;

    check-cast p2, Landroid/util/Pair;

    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->$r8$lambda$xYFwbSMM3rQ_Wd_WyXAC3ds0ZQA(Landroid/util/Pair;Landroid/util/Pair;)I

    move-result p0

    return p0
.end method
