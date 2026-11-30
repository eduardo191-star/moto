.class public Lcom/android/server/biometrics/sensors/face/FaceShellCommand;
.super Landroid/os/ShellCommand;
.source "FaceShellCommand.java"


# instance fields
.field private final mService:Lcom/android/server/biometrics/sensors/face/FaceService;


# direct methods
.method public constructor <init>(Lcom/android/server/biometrics/sensors/face/FaceService;)V
    .registers 2
    .param p1, "service"    # Lcom/android/server/biometrics/sensors/face/FaceService;

    .line 28
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/android/server/biometrics/sensors/face/FaceShellCommand;->mService:Lcom/android/server/biometrics/sensors/face/FaceService;

    .line 30
    return-void
.end method

.method private doHelp()I
    .registers 2

    .line 69
    invoke-virtual {p0}, Lcom/android/server/biometrics/sensors/face/FaceShellCommand;->onHelp()V

    .line 70
    const/4 v0, 0x0

    return v0
.end method

.method private doNotify()I
    .registers 2

    .line 79
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/face/FaceShellCommand;->mService:Lcom/android/server/biometrics/sensors/face/FaceService;

    invoke-virtual {v0}, Lcom/android/server/biometrics/sensors/face/FaceService;->sendFaceReEnrollNotification()V

    .line 80
    const/4 v0, 0x0

    return v0
.end method

.method private doSync()I
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/android/server/biometrics/sensors/face/FaceShellCommand;->mService:Lcom/android/server/biometrics/sensors/face/FaceService;

    invoke-virtual {v0}, Lcom/android/server/biometrics/sensors/face/FaceService;->syncEnrollmentsNow()V

    .line 75
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 7
    .param p1, "cmd"    # Ljava/lang/String;

    .line 34
    const/4 v0, 0x1

    if-nez p1, :cond_7

    .line 35
    invoke-virtual {p0}, Lcom/android/server/biometrics/sensors/face/FaceShellCommand;->onHelp()V

    .line 36
    return v0

    .line 40
    :cond_7
    const/4 v1, -0x1

    :try_start_8
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_78

    :cond_f
    goto :goto_32

    :sswitch_10
    const-string/jumbo v0, "notification"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    goto :goto_33

    .line 50
    :catch_1b
    move-exception v0

    goto :goto_5e

    .line 40
    :sswitch_1d
    const-string/jumbo v2, "sync"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_33

    :sswitch_27
    const-string/jumbo v0, "help"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    goto :goto_33

    :goto_32
    move v0, v1

    :goto_33
    packed-switch v0, :pswitch_data_86

    .line 48
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unrecognized command: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 52
    goto :goto_77

    .line 46
    :pswitch_4f
    invoke-direct {p0}, Lcom/android/server/biometrics/sensors/face/FaceShellCommand;->doNotify()I

    move-result v0

    return v0

    .line 44
    :pswitch_54
    invoke-direct {p0}, Lcom/android/server/biometrics/sensors/face/FaceShellCommand;->doSync()I

    move-result v0

    return v0

    .line 42
    :pswitch_59
    invoke-direct {p0}, Lcom/android/server/biometrics/sensors/face/FaceShellCommand;->doHelp()I

    move-result v0
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_5d} :catch_1b

    return v0

    .line 50
    :goto_5e
    nop

    .line 51
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 53
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_77
    return v1

    :sswitch_data_78
    .sparse-switch
        0x30cf41 -> :sswitch_27
        0x361a9b -> :sswitch_1d
        0x237a88eb -> :sswitch_10
    .end sparse-switch

    :pswitch_data_86
    .packed-switch 0x0
        :pswitch_59
        :pswitch_54
        :pswitch_4f
    .end packed-switch
.end method

.method public onHelp()V
    .registers 3

    .line 58
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 59
    .local v0, "pw":Ljava/io/PrintWriter;
    const-string v1, "Face Service commands:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 60
    const-string v1, "  help"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 61
    const-string v1, "      Print this help text."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 62
    const-string v1, "  sync"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 63
    const-string v1, "      Sync enrollments now (virtualized sensors only)."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 64
    const-string v1, "  notification"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 65
    const-string v1, "     Sends a Face re-enrollment notification"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 66
    return-void
.end method
