.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager;

.field public final synthetic f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

.field public final synthetic f$2:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda10;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda10;->f$2:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda10;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda10;->f$2:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    invoke-static {v0, v1, p0}, Lcom/android/server/uwb/UwbSessionManager;->$r8$lambda$68q7pCdIbWReMh64Fy7cNYvsB54(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;

    move-result-object p0

    return-object p0
.end method
