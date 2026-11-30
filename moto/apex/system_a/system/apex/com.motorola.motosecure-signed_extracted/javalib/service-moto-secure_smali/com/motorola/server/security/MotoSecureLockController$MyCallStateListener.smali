.class Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;
.super Landroid/telephony/TelephonyCallback;
.source "MotoSecureLockController.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$CallStateListener;


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/MotoSecureLockController;


# direct methods
.method private constructor <init>(Lcom/motorola/server/security/MotoSecureLockController;)V
    .registers 2

    .line 95
    iput-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/motorola/server/security/MotoSecureLockController;Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;-><init>(Lcom/motorola/server/security/MotoSecureLockController;)V

    return-void
.end method


# virtual methods
.method public onCallStateChanged(I)V
    .registers 5

    .line 98
    invoke-static {}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {v0}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$fgetmPreviousState(Lcom/motorola/server/security/MotoSecureLockController;)I

    move-result v0

    if-ne p1, v0, :cond_2a

    .line 100
    invoke-static {}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "no state change; ignore"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 104
    :cond_2a
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {v0, p1}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$misOutgoingCall(Lcom/motorola/server/security/MotoSecureLockController;I)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$fputmIsOutgoingCall(Lcom/motorola/server/security/MotoSecureLockController;Z)V

    .line 105
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {v0, p1}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$fputmPreviousState(Lcom/motorola/server/security/MotoSecureLockController;I)V

    .line 106
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {v0}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$fgetmIsOutgoingCall(Lcom/motorola/server/security/MotoSecureLockController;)Z

    move-result v0

    if-eqz v0, :cond_41

    return-void

    :cond_41
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq v0, p1, :cond_47

    if-ne v1, p1, :cond_82

    .line 112
    :cond_47
    iget-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {p1}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$fgetmContext(Lcom/motorola/server/security/MotoSecureLockController;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "telecom"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telecom/TelecomManager;

    .line 113
    invoke-virtual {p1}, Landroid/telecom/TelecomManager;->getDefaultDialerPackage()Ljava/lang/String;

    move-result-object p1

    .line 114
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {v0}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$fgetmContext(Lcom/motorola/server/security/MotoSecureLockController;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v2, p1}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$mgetPackageUid(Lcom/motorola/server/security/MotoSecureLockController;Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 116
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-virtual {v0, p1}, Lcom/motorola/server/security/MotoSecureLockController;->isEnforcedForUid(I)Z

    move-result p1

    if-eqz p1, :cond_82

    .line 117
    invoke-static {}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "muting microphone as mic is protected by moto secure lock"

    invoke-static {p1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {p1}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$fgetmAudioManager(Lcom/motorola/server/security/MotoSecureLockController;)Landroid/media/AudioManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/media/AudioManager;->setMicrophoneMute(Z)V

    .line 121
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController$MyCallStateListener;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$mforceUnlockDeviceInternal(Lcom/motorola/server/security/MotoSecureLockController;)V

    :cond_82
    return-void
.end method
