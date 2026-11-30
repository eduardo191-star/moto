.class Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap$1;
.super Landroid/hardware/face/FaceManager$EnrollmentCallback;
.source "FaceManager_wrap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;


# direct methods
.method constructor <init>(Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;)V
    .registers 2
    .param p1, "this$0"    # Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap$1;->this$0:Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;

    invoke-direct {p0}, Landroid/hardware/face/FaceManager$EnrollmentCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onEnrollmentError(ILjava/lang/CharSequence;)V
    .registers 4
    .param p1, "errMsgId"    # I
    .param p2, "errString"    # Ljava/lang/CharSequence;

    .line 109
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap$1;->this$0:Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;

    invoke-virtual {v0, p1, p2}, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;->onEnrollmentError(ILjava/lang/CharSequence;)V

    .line 110
    return-void
.end method

.method public onEnrollmentHelp(ILjava/lang/CharSequence;)V
    .registers 4
    .param p1, "helpMsgId"    # I
    .param p2, "helpString"    # Ljava/lang/CharSequence;

    .line 113
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap$1;->this$0:Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;

    invoke-virtual {v0, p1, p2}, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;->onEnrollmentHelp(ILjava/lang/CharSequence;)V

    .line 114
    return-void
.end method

.method public onEnrollmentProgress(I)V
    .registers 3
    .param p1, "remaining"    # I

    .line 117
    iget-object v0, p0, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap$1;->this$0:Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;

    invoke-virtual {v0, p1}, Lmotorola/wrap/android/hardware/face/FaceManager_wrap$EnrollmentCallback_wrap;->onEnrollmentProgress(I)V

    .line 118
    return-void
.end method
