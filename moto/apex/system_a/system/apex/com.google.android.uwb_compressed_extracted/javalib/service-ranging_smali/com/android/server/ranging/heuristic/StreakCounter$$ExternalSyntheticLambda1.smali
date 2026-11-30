.class public final synthetic Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/ranging/RangingData;


# direct methods
.method public synthetic constructor <init>(Landroid/ranging/RangingData;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda1;->f$0:Landroid/ranging/RangingData;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda1;->f$0:Landroid/ranging/RangingData;

    check-cast p1, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    invoke-static {p0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter;->$r8$lambda$1dgI0IBAjcArqp3dKvnGwLVphwA(Landroid/ranging/RangingData;Lcom/android/server/ranging/heuristic/StreakCounter$Streak;)V

    return-void
.end method
