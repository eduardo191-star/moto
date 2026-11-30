.class Lcom/android/server/wm/ThreeFingerPointerEventListener$CallTelephonyCallback;
.super Landroid/telephony/TelephonyCallback;
.source "ThreeFingerPointerEventListener.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$CallStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/ThreeFingerPointerEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallTelephonyCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;


# direct methods
.method constructor <init>(Lcom/android/server/wm/ThreeFingerPointerEventListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 384
    iput-object p1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$CallTelephonyCallback;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    .line 385
    return-void
.end method


# virtual methods
.method public onCallStateChanged(I)V
    .registers 5
    .param p1, "state"    # I

    .line 389
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$CallTelephonyCallback;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCallStateChanged state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$mlog(Lcom/android/server/wm/ThreeFingerPointerEventListener;Ljava/lang/String;)V

    .line 390
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$CallTelephonyCallback;->this$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1d

    const/4 v1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    invoke-static {v0, v1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->-$$Nest$fputisInCallState(Lcom/android/server/wm/ThreeFingerPointerEventListener;Z)V

    .line 391
    return-void
.end method
