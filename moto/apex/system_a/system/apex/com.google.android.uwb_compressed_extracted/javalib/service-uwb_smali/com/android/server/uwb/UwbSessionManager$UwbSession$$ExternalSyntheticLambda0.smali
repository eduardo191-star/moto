.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

.field public final synthetic f$1:Landroid/uwb/UwbAddress;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda0;->f$1:Landroid/uwb/UwbAddress;

    return-void
.end method


# virtual methods
.method public final onAlarm()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$UwbSession$$ExternalSyntheticLambda0;->f$1:Landroid/uwb/UwbAddress;

    invoke-static {v0, p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->$r8$lambda$yH91iNQt6VsmVkqjaE0YxOUwl_0(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;)V

    return-void
.end method
