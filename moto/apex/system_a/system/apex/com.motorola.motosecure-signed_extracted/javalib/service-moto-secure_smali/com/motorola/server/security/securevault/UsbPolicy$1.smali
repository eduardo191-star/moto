.class Lcom/motorola/server/security/securevault/UsbPolicy$1;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "UsbPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/securevault/UsbPolicy;

.field final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/securevault/UsbPolicy;Ljava/lang/Runnable;)V
    .registers 3

    .line 141
    iput-object p1, p0, Lcom/motorola/server/security/securevault/UsbPolicy$1;->this$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/UsbPolicy$1;->val$runnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .registers 4

    .line 144
    invoke-super {p0, p1, p2}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;->onAuthenticationError(ILjava/lang/CharSequence;)V

    .line 145
    iget-object p0, p0, Lcom/motorola/server/security/securevault/UsbPolicy$1;->this$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AuthenticationCallback - Error: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method public onAuthenticationFailed()V
    .registers 2

    .line 156
    invoke-super {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;->onAuthenticationFailed()V

    .line 157
    iget-object p0, p0, Lcom/motorola/server/security/securevault/UsbPolicy$1;->this$0:Lcom/motorola/server/security/securevault/UsbPolicy;

    const-string v0, "AuthenticationCallback - Failed"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .registers 2

    .line 150
    invoke-super {p0, p1}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;->onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V

    .line 151
    iget-object p0, p0, Lcom/motorola/server/security/securevault/UsbPolicy$1;->val$runnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
