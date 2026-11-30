.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

.field public final synthetic f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda5;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda5;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    invoke-static {v0, p0}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->$r8$lambda$09WPcITc0DZHz4xB6ISQYm3luJI(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
