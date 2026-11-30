.class public final synthetic Lcom/android/server/wm/ThreeFingerPointerEventListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/app/KeyguardManager$KeyguardLockedStateListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wm/ThreeFingerPointerEventListener;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    return-void
.end method


# virtual methods
.method public final onKeyguardLockedStateChanged(Z)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wm/ThreeFingerPointerEventListener;

    invoke-static {v0, p1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->$r8$lambda$BBO3w72-ABRJmHF-knSoeWoAKoc(Lcom/android/server/wm/ThreeFingerPointerEventListener;Z)V

    return-void
.end method
