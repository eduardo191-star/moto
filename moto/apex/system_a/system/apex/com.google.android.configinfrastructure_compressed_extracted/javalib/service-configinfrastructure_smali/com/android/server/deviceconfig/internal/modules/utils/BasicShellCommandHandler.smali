.class public abstract Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;
.super Ljava/lang/Object;
.source "BasicShellCommandHandler.java"


# instance fields
.field private mArgPos:I

.field private mArgs:[Ljava/lang/String;

.field private mCmd:Ljava/lang/String;

.field private mCurArgData:Ljava/lang/String;

.field private mErr:Ljava/io/FileDescriptor;

.field private mErrPrintWriter:Ljava/io/PrintWriter;

.field private mFileErr:Ljava/io/FileOutputStream;

.field private mFileIn:Ljava/io/FileInputStream;

.field private mFileOut:Ljava/io/FileOutputStream;

.field private mIn:Ljava/io/FileDescriptor;

.field private mInputStream:Ljava/io/InputStream;

.field private mOut:Ljava/io/FileDescriptor;

.field private mOutPrintWriter:Ljava/io/PrintWriter;

.field private mTarget:Landroid/os/Binder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I
    .registers 15

    const/4 v0, 0x0

    if-eqz p5, :cond_11

    .line 78
    array-length v1, p5

    if-lez v1, :cond_11

    .line 79
    aget-object v0, p5, v0

    const/4 v1, 0x1

    move v8, v1

    :goto_a
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    goto :goto_15

    :cond_11
    const/4 v1, 0x0

    move v8, v0

    move-object v0, v1

    goto :goto_a

    .line 85
    :goto_15
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->init(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;I)V

    .line 86
    iput-object v0, v2, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mCmd:Ljava/lang/String;

    .line 97
    :try_start_1a
    invoke-virtual {v2, v0}, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->onCommand(Ljava/lang/String;)I

    move-result p0
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_2d

    .line 110
    iget-object p1, v2, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    if-eqz p1, :cond_25

    .line 111
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    .line 113
    :cond_25
    iget-object p1, v2, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    if-eqz p1, :cond_2c

    .line 114
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    :cond_2c
    return p0

    :catchall_2d
    move-exception v0

    move-object p0, v0

    .line 104
    :try_start_2f
    invoke-virtual {v2}, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p1

    .line 105
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 106
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Exception occurred while executing \'"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, v2, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mCmd:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\':"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 107
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    :try_end_54
    .catchall {:try_start_2f .. :try_end_54} :catchall_64

    .line 110
    iget-object p0, v2, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    if-eqz p0, :cond_5b

    .line 111
    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    .line 113
    :cond_5b
    iget-object p0, v2, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    if-eqz p0, :cond_62

    .line 114
    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    :cond_62
    const/4 p0, -0x1

    return p0

    :catchall_64
    move-exception v0

    move-object p0, v0

    .line 110
    iget-object p1, v2, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    if-eqz p1, :cond_6d

    .line 111
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    .line 113
    :cond_6d
    iget-object p1, v2, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    if-eqz p1, :cond_74

    .line 114
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    .line 117
    :cond_74
    throw p0
.end method

.method public getErrPrintWriter()Ljava/io/PrintWriter;
    .registers 3

    .line 170
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mErr:Ljava/io/FileDescriptor;

    if-nez v0, :cond_9

    .line 171
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    return-object p0

    .line 173
    :cond_9
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    if-nez v0, :cond_18

    .line 174
    new-instance v0, Ljava/io/PrintWriter;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->getRawErrorStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    .line 176
    :cond_18
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    return-object p0
.end method

.method public getOutPrintWriter()Ljava/io/PrintWriter;
    .registers 3

    .line 143
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    if-nez v0, :cond_f

    .line 144
    new-instance v0, Ljava/io/PrintWriter;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->getRawOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    .line 146
    :cond_f
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    return-object p0
.end method

.method public getRawErrorStream()Ljava/io/OutputStream;
    .registers 3

    .line 160
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mFileErr:Ljava/io/FileOutputStream;

    if-nez v0, :cond_d

    .line 161
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mErr:Ljava/io/FileDescriptor;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mFileErr:Ljava/io/FileOutputStream;

    .line 163
    :cond_d
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mFileErr:Ljava/io/FileOutputStream;

    return-object p0
.end method

.method public getRawOutputStream()Ljava/io/OutputStream;
    .registers 3

    .line 133
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mFileOut:Ljava/io/FileOutputStream;

    if-nez v0, :cond_d

    .line 134
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mOut:Ljava/io/FileDescriptor;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mFileOut:Ljava/io/FileOutputStream;

    .line 136
    :cond_d
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mFileOut:Ljava/io/FileOutputStream;

    return-object p0
.end method

.method public init(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;I)V
    .registers 7

    .line 58
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mTarget:Landroid/os/Binder;

    .line 59
    iput-object p2, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mIn:Ljava/io/FileDescriptor;

    .line 60
    iput-object p3, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mOut:Ljava/io/FileDescriptor;

    .line 61
    iput-object p4, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mErr:Ljava/io/FileDescriptor;

    .line 62
    iput-object p5, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mArgs:[Ljava/lang/String;

    const/4 p1, 0x0

    .line 63
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mCmd:Ljava/lang/String;

    .line 64
    iput p6, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mArgPos:I

    .line 65
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mCurArgData:Ljava/lang/String;

    .line 66
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mFileIn:Ljava/io/FileInputStream;

    .line 67
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mFileOut:Ljava/io/FileOutputStream;

    .line 68
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mFileErr:Ljava/io/FileOutputStream;

    .line 69
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    .line 70
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    .line 71
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->mInputStream:Ljava/io/InputStream;

    return-void
.end method

.method public abstract onCommand(Ljava/lang/String;)I
.end method
