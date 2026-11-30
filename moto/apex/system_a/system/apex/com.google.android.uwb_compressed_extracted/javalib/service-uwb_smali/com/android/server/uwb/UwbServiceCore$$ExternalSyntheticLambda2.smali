.class public final synthetic Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbServiceCore;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:[B

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbServiceCore;III[BLjava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/uwb/UwbServiceCore;

    iput p2, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$1:I

    iput p3, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$2:I

    iput p4, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$3:I

    iput-object p5, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$4:[B

    iput-object p6, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/uwb/UwbServiceCore;

    iget v1, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$1:I

    iget v2, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$2:I

    iget v3, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$3:I

    iget-object v4, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$4:[B

    iget-object v5, p0, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticLambda2;->f$5:Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/android/server/uwb/UwbServiceCore;->$r8$lambda$9WgaWO7DAsm8BgmBeLELBQeSVjI(Lcom/android/server/uwb/UwbServiceCore;III[BLjava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
