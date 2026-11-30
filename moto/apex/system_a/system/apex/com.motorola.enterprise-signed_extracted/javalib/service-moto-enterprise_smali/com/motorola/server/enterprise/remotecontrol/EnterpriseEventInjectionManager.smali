.class Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;
.super Ljava/lang/Object;
.source "EnterpriseEventInjectionManager.java"


# static fields
.field private static DEFAULT_INJECTION_MODE:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String; = "EnterpriseEventInjectionManager"


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method protected checkCert(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 48
    sget-object v0, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkCert("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    iget-object p0, p0, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->mContext:Landroid/content/Context;

    invoke-static {p0, p2}, Lcom/motorola/server/enterprise/utils/CertificateUtils;->getSHA256Certificates(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 51
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 52
    sget-object v1, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Checking for: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 54
    const-string p0, "Certificate match!"

    invoke-static {v1, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    .line 58
    :cond_5c
    sget-object p0, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->LOG_TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "No certificate match for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method protected injectKeyEvent(IIZLjava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 81
    sget-object v0, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "EventInjectionManager call - injectKeyEvent()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p3, :cond_14

    .line 84
    :try_start_b
    invoke-virtual {p0, p4, p5}, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->checkCert(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_27

    goto :goto_14

    :catch_12
    move-exception p0

    goto :goto_28

    .line 85
    :cond_14
    :goto_14
    new-instance p0, Landroid/app/Instrumentation;

    invoke-direct {p0}, Landroid/app/Instrumentation;-><init>()V

    if-ne p1, v1, :cond_1f

    .line 88
    invoke-virtual {p0, p2}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    goto :goto_27

    .line 90
    :cond_1f
    new-instance p1, Landroid/view/KeyEvent;

    invoke-direct {p1, v0, p2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 92
    invoke-virtual {p0, p1}, Landroid/app/Instrumentation;->sendKeySync(Landroid/view/KeyEvent;)V
    :try_end_27
    .catch Ljava/lang/SecurityException; {:try_start_b .. :try_end_27} :catch_12

    :cond_27
    :goto_27
    return v1

    .line 96
    :goto_28
    sget-object p1, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method protected injectKeyInput(Landroid/view/KeyEvent;ZLjava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 120
    sget-object v0, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "EventInjectionManager call - injectKeyInput()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_12

    .line 123
    :try_start_9
    invoke-virtual {p0, p3, p4}, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->checkCert(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    goto :goto_12

    :catch_10
    move-exception p0

    goto :goto_1c

    .line 124
    :cond_12
    :goto_12
    new-instance p0, Landroid/app/Instrumentation;

    invoke-direct {p0}, Landroid/app/Instrumentation;-><init>()V

    .line 125
    invoke-virtual {p0, p1}, Landroid/app/Instrumentation;->sendKeySync(Landroid/view/KeyEvent;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_1a} :catch_10

    :cond_1a
    const/4 p0, 0x1

    return p0

    .line 128
    :goto_1c
    sget-object p1, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method protected injectKeyMotion(Landroid/view/MotionEvent;ZLjava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 151
    sget-object v0, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "EventInjectionManager call - injectKeyMotion()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    if-nez p2, :cond_13

    .line 155
    :try_start_a
    invoke-virtual {p0, p3, p4}, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->checkCert(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_27

    goto :goto_13

    :catch_11
    move-exception p0

    goto :goto_1e

    .line 157
    :cond_13
    :goto_13
    invoke-static {}, Landroid/hardware/input/InputManager;->getInstance()Landroid/hardware/input/InputManager;

    move-result-object p0

    sget p2, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->DEFAULT_INJECTION_MODE:I

    invoke-virtual {p0, p1, p2}, Landroid/hardware/input/InputManager;->injectInputEvent(Landroid/view/InputEvent;I)Z

    move-result v0
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1d} :catch_11

    goto :goto_27

    .line 160
    :goto_1e
    sget-object p1, Lcom/motorola/server/enterprise/remotecontrol/EnterpriseEventInjectionManager;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    :goto_27
    return v0
.end method
