.class public final synthetic Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbSessionManager;

.field public final synthetic f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:[B


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;II[B)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iput-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iput p3, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;->f$2:I

    iput p4, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;->f$3:I

    iput-object p5, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;->f$4:[B

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;->f$1:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iget v2, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;->f$2:I

    iget v3, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;->f$3:I

    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$$ExternalSyntheticLambda11;->f$4:[B

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/uwb/UwbSessionManager;->$r8$lambda$any3Ey6eIgsrcimnq5TwklzPuII(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;II[B)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
