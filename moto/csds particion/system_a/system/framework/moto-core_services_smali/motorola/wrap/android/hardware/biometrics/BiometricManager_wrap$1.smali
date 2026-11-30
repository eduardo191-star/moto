.class Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;
.super Landroid/hardware/biometrics/BiometricStateListener;
.source "BiometricManager_wrap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;


# direct methods
.method public static synthetic $r8$lambda$BnibxnSQstwLFRRcXIp4kMyrmHk(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;IIZ)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->lambda$onEnrollmentsChanged$2(IIZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$QQvAcbH1-lvjE3WNbwTLafG8Z1g(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;I)V
    .registers 2

    invoke-direct {p0, p1}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->lambda$onStateChanged$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$sdM27HYIyPwX6nawTIy7XO8ntDM(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;I)V
    .registers 2

    invoke-direct {p0, p1}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->lambda$onAuthenticationStateChanged$1(I)V

    return-void
.end method

.method constructor <init>(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)V
    .registers 2
    .param p1, "this$0"    # Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricStateListener;-><init>()V

    return-void
.end method

.method private synthetic lambda$onAuthenticationStateChanged$1(I)V
    .registers 4
    .param p1, "newState"    # I

    .line 66
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmBiometricStateListener_wraps(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;

    .line 67
    .local v1, "biometricStateListener_wrap":Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
    if-eqz v1, :cond_1b

    .line 68
    invoke-virtual {v1, p1}, Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;->onAuthenticationStateChanged(I)V

    .line 70
    .end local v1    # "biometricStateListener_wrap":Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
    :cond_1b
    goto :goto_a

    .line 71
    :cond_1c
    return-void
.end method

.method private synthetic lambda$onEnrollmentsChanged$2(IIZ)V
    .registers 6
    .param p1, "userId"    # I
    .param p2, "sensorId"    # I
    .param p3, "hasEnrollments"    # Z

    .line 84
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmBiometricStateListener_wraps(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;

    .line 85
    .local v1, "biometricStateListener_wrap":Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
    if-eqz v1, :cond_1b

    .line 86
    invoke-virtual {v1, p1, p2, p3}, Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;->onEnrollmentsChanged(IIZ)V

    .line 89
    .end local v1    # "biometricStateListener_wrap":Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
    :cond_1b
    goto :goto_a

    .line 90
    :cond_1c
    return-void
.end method

.method private synthetic lambda$onStateChanged$0(I)V
    .registers 4
    .param p1, "newState"    # I

    .line 48
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmBiometricStateListener_wraps(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;

    .line 49
    .local v1, "biometricStateListener_wrap":Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
    if-eqz v1, :cond_1b

    .line 50
    invoke-virtual {v1, p1}, Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;->onStateChanged(I)V

    .line 52
    .end local v1    # "biometricStateListener_wrap":Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;
    :cond_1b
    goto :goto_a

    .line 53
    :cond_1c
    return-void
.end method


# virtual methods
.method public onAuthenticationStateChanged(I)V
    .registers 5
    .param p1, "newState"    # I

    .line 58
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmContext(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_54

    .line 59
    invoke-static {}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAuthenticationStateChanged newState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 60
    invoke-static {p1}, Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;->authenticationStateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wraps.size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v2}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmBiometricStateListener_wraps(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v2

    .line 61
    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v2}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmContext(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/content/Context;

    move-result-object v2

    .line 62
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 59
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    :cond_54
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmHandler(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmHandler(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1$$ExternalSyntheticLambda2;-><init>(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 72
    :cond_6a
    return-void
.end method

.method public onEnrollmentsChanged(IIZ)V
    .registers 7
    .param p1, "userId"    # I
    .param p2, "sensorId"    # I
    .param p3, "hasEnrollments"    # Z

    .line 76
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmContext(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_64

    .line 77
    invoke-static {}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEnrollmentsChanged userId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " sensorId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " hasEnrollments="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wraps.size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v2}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmBiometricStateListener_wraps(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v2

    .line 79
    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v2}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmContext(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/content/Context;

    move-result-object v2

    .line 80
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 77
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    :cond_64
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmHandler(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_7a

    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmHandler(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2, p3}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1$$ExternalSyntheticLambda1;-><init>(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;IIZ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 91
    :cond_7a
    return-void
.end method

.method public onStateChanged(I)V
    .registers 5
    .param p1, "newState"    # I

    .line 40
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmContext(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_54

    .line 41
    invoke-static {}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onStateChanged newState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 42
    invoke-static {p1}, Lmotorola/wrap/android/hardware/biometrics/BiometricStateListener_wrap;->stateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wraps.size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v2}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmBiometricStateListener_wraps(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v2

    .line 43
    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v2}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmContext(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/content/Context;

    move-result-object v2

    .line 44
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 41
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    :cond_54
    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmHandler(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;->this$0:Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;

    invoke-static {v0}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;->-$$Nest$fgetmHandler(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1$$ExternalSyntheticLambda0;-><init>(Lmotorola/wrap/android/hardware/biometrics/BiometricManager_wrap$1;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 54
    :cond_6a
    return-void
.end method
