.class public final synthetic Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/BaseRangingSession;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/BaseRangingSession;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/session/BaseRangingSession;

    return-void
.end method


# virtual methods
.method public final onAlarm()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {p0}, Lcom/android/server/ranging/session/BaseRangingSession;->$r8$lambda$OnrNqn1Q270UuuUlQREnkwP25GM(Lcom/android/server/ranging/session/BaseRangingSession;)V

    return-void
.end method
