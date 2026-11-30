.class public Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;
.super Ljava/lang/Object;
.source "FaceManager_wrap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmotorola/wrap/android/hardware/face/FaceManager_wrap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EnrollmentCallback_wrap"
.end annotation


# instance fields
.field private mCallback:Landroid/hardware/face/FaceManager$EnrollmentCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    new-instance v0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap$1;

    invoke-direct {v0, p0}, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap$1;-><init>(Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;)V

    iput-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;->mCallback:Landroid/hardware/face/FaceManager$EnrollmentCallback;

    return-void
.end method


# virtual methods
.method public getCallback()Landroid/hardware/face/FaceManager$EnrollmentCallback;
    .registers 2

    .line 125
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;->mCallback:Landroid/hardware/face/FaceManager$EnrollmentCallback;

    return-object v0
.end method

.method public onEnrollmentError(ILjava/lang/CharSequence;)V
    .registers 3
    .param p1, "errMsgId"    # I
    .param p2, "errString"    # Ljava/lang/CharSequence;

    .line 129
    return-void
.end method

.method public onEnrollmentHelp(ILjava/lang/CharSequence;)V
    .registers 3
    .param p1, "helpMsgId"    # I
    .param p2, "helpString"    # Ljava/lang/CharSequence;

    .line 132
    return-void
.end method

.method public onEnrollmentProgress(I)V
    .registers 2
    .param p1, "remaining"    # I

    .line 135
    return-void
.end method
