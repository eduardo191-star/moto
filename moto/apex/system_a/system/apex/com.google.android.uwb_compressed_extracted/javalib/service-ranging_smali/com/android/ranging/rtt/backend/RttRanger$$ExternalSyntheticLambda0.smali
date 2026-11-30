.class public final synthetic Lcom/android/ranging/rtt/backend/RttRanger$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field public final synthetic f$0:Lcom/android/ranging/rtt/backend/RttRanger;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ranging/rtt/backend/RttRanger;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRanger$$ExternalSyntheticLambda0;->f$0:Lcom/android/ranging/rtt/backend/RttRanger;

    return-void
.end method


# virtual methods
.method public final onAlarm()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRanger$$ExternalSyntheticLambda0;->f$0:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRanger;->$r8$lambda$DIV_FVo65XnfVIc90EsUJIW8e7c(Lcom/android/ranging/rtt/backend/RttRanger;)V

    return-void
.end method
