.class Lcom/android/server/policy/PhoneWindowManager$Injector$1;
.super Ljava/lang/Object;
.source "PhoneWindowManager.java"

# interfaces
.implements Lcom/android/server/policy/keyguard/KeyguardStateMonitor$StateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/policy/PhoneWindowManager$Injector;->getKeyguardServiceDelegate()Lcom/android/server/policy/keyguard/KeyguardServiceDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/policy/PhoneWindowManager$Injector;


# direct methods
.method constructor <init>(Lcom/android/server/policy/PhoneWindowManager$Injector;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/policy/PhoneWindowManager$Injector;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2290
    iput-object p1, p0, Lcom/android/server/policy/PhoneWindowManager$Injector$1;->this$0:Lcom/android/server/policy/PhoneWindowManager$Injector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShowingChanged()V
    .registers 3

    .line 2298
    invoke-static {}, Lcom/motorola/server/policy/MotoAppLockController;->getInstance()Lcom/motorola/server/policy/MotoAppLockController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 2299
    iget-object v0, p0, Lcom/android/server/policy/PhoneWindowManager$Injector$1;->this$0:Lcom/android/server/policy/PhoneWindowManager$Injector;

    invoke-static {v0}, Lcom/android/server/policy/PhoneWindowManager$Injector;->-$$Nest$fgetmPhoneWindowManager(Lcom/android/server/policy/PhoneWindowManager$Injector;)Lcom/android/server/policy/PhoneWindowManager;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/policy/PhoneWindowManager;->mKeyguardDelegate:Lcom/android/server/policy/keyguard/KeyguardServiceDelegate;

    invoke-virtual {v0}, Lcom/android/server/policy/keyguard/KeyguardServiceDelegate;->hasKeyguard()Z

    move-result v0

    nop

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/android/server/policy/PhoneWindowManager$Injector$1;->this$0:Lcom/android/server/policy/PhoneWindowManager$Injector;

    invoke-static {v0}, Lcom/android/server/policy/PhoneWindowManager$Injector;->-$$Nest$fgetmPhoneWindowManager(Lcom/android/server/policy/PhoneWindowManager$Injector;)Lcom/android/server/policy/PhoneWindowManager;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/policy/PhoneWindowManager;->mKeyguardDelegate:Lcom/android/server/policy/keyguard/KeyguardServiceDelegate;

    .line 2300
    invoke-virtual {v0}, Lcom/android/server/policy/keyguard/KeyguardServiceDelegate;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 v0, 0x1

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    nop

    .line 2301
    .local v0, "isKeyguardShowing":Z
    invoke-static {}, Lcom/motorola/server/policy/MotoAppLockController;->getInstance()Lcom/motorola/server/policy/MotoAppLockController;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/motorola/server/policy/MotoAppLockController;->onKeyguardShowingChanged(Z)V

    .line 2303
    .end local v0    # "isKeyguardShowing":Z
    :cond_32
    iget-object v0, p0, Lcom/android/server/policy/PhoneWindowManager$Injector$1;->this$0:Lcom/android/server/policy/PhoneWindowManager$Injector;

    invoke-static {v0}, Lcom/android/server/policy/PhoneWindowManager$Injector;->-$$Nest$fgetmWindowManagerFuncs(Lcom/android/server/policy/PhoneWindowManager$Injector;)Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;->onKeyguardShowingAndNotOccludedChanged()V

    .line 2304
    return-void
.end method

.method public onTrustedChanged()V
    .registers 2

    .line 2293
    iget-object v0, p0, Lcom/android/server/policy/PhoneWindowManager$Injector$1;->this$0:Lcom/android/server/policy/PhoneWindowManager$Injector;

    invoke-static {v0}, Lcom/android/server/policy/PhoneWindowManager$Injector;->-$$Nest$fgetmWindowManagerFuncs(Lcom/android/server/policy/PhoneWindowManager$Injector;)Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;->notifyKeyguardTrustedChanged()V

    .line 2294
    return-void
.end method
