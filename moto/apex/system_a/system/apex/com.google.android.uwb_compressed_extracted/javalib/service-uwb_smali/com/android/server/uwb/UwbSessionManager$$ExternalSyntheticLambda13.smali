.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/android/server/uwb/UwbSessionManager$UwbSession;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager;ILcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iput p2, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda13;->f$1:I

    iput-object p3, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda13;->f$2:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iget v1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda13;->f$1:I

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda13;->f$2:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    invoke-static {v0, v1, p0}, Lcom/android/server/uwb/UwbSessionManager;->$r8$lambda$HpJvgwVr3rvCz26Cko_FsjyKpxk(Lcom/android/server/uwb/UwbSessionManager;ILcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
