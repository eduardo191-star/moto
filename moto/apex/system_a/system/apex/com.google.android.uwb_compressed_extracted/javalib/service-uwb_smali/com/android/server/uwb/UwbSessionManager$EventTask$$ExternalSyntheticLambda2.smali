.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

.field public final synthetic f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iput-boolean p3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda2;->f$2:Z

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/uwb/UwbSessionManager$EventTask;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iget-boolean p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda2;->f$2:Z

    invoke-static {v0, v1, p0}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->$r8$lambda$w1qco6fPckA_VG6BsjgJ1ZOjgrQ(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
