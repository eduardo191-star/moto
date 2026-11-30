.class public final synthetic Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/heuristic/StreakCounter;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/heuristic/StreakCounter;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/ranging/heuristic/StreakCounter;

    return-void
.end method


# virtual methods
.method public final onAlarm()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/ranging/heuristic/StreakCounter;

    invoke-static {p0}, Lcom/android/server/ranging/heuristic/StreakCounter;->$r8$lambda$hOle5RDGUtonf3yXrj5ZszJAaNM(Lcom/android/server/ranging/heuristic/StreakCounter;)V

    return-void
.end method
