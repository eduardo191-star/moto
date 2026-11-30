.class public abstract Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;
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
    .registers 16

    .line 78
    const-string v1, "Exception occurred while executing \'"

    const/4 v0, 0x0

    if-eqz p5, :cond_13

    array-length v2, p5

    if-lez v2, :cond_13

    .line 79
    aget-object v0, p5, v0

    const/4 v2, 0x1

    move v9, v2

    :goto_c
    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    goto :goto_17

    :cond_13
    const/4 v2, 0x0

    move v9, v0

    move-object v0, v2

    goto :goto_c

    .line 85
    :goto_17
    invoke-virtual/range {v3 .. v9}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->init(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;I)V

    .line 86
    iput-object v0, v3, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mCmd:Ljava/lang/String;

    .line 97
    :try_start_1c
    invoke-virtual {v3, v0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->onCommand(Ljava/lang/String;)I

    move-result p0
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_2f

    .line 110
    iget-object p1, v3, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    if-eqz p1, :cond_27

    .line 111
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    .line 113
    :cond_27
    iget-object p1, v3, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    if-eqz p1, :cond_2e

    .line 114
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    :cond_2e
    return p0

    :catchall_2f
    move-exception v0

    move-object p0, v0

    .line 104
    :try_start_31
    invoke-virtual {v3}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object p1

    .line 105
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 106
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, v3, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mCmd:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\':"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 107
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    :try_end_51
    .catchall {:try_start_31 .. :try_end_51} :catchall_61

    .line 110
    iget-object p0, v3, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    if-eqz p0, :cond_58

    .line 111
    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    .line 113
    :cond_58
    iget-object p0, v3, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    if-eqz p0, :cond_5f

    .line 114
    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    :cond_5f
    const/4 p0, -0x1

    return p0

    :catchall_61
    move-exception v0

    move-object p0, v0

    .line 110
    iget-object p1, v3, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    if-eqz p1, :cond_6a

    .line 111
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    .line 113
    :cond_6a
    iget-object p1, v3, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    if-eqz p1, :cond_71

    .line 114
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    .line 117
    :cond_71
    throw p0
.end method

.method public getErrPrintWriter()Ljava/io/PrintWriter;
    .registers 3

    .line 170
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mErr:Ljava/io/FileDescriptor;

    if-nez v0, :cond_9

    .line 171
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    return-object p0

    .line 173
    :cond_9
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    if-nez v0, :cond_18

    .line 174
    new-instance v0, Ljava/io/PrintWriter;

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getRawErrorStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    .line 176
    :cond_18
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    return-object p0
.end method

.method public getNextArg()Ljava/lang/String;
    .registers 5

    .line 244
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mCurArgData:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 246
    iput-object v1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mCurArgData:Ljava/lang/String;

    return-object v0

    .line 248
    :cond_8
    iget v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgPos:I

    iget-object v2, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgs:[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_16

    add-int/lit8 v1, v0, 0x1

    .line 249
    iput v1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgPos:I

    aget-object p0, v2, v0

    return-object p0

    :cond_16
    return-object v1
.end method

.method public getNextArgRequired()Ljava/lang/String;
    .registers 4

    .line 292
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 294
    :cond_7
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgs:[Ljava/lang/String;

    iget p0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgPos:I

    add-int/lit8 p0, p0, -0x1

    aget-object p0, v0, p0

    .line 295
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Argument expected after \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\""

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getNextOption()Ljava/lang/String;
    .registers 6

    .line 211
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mCurArgData:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_4e

    .line 215
    iget v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgPos:I

    iget-object v2, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgs:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    if-lt v0, v3, :cond_e

    return-object v4

    .line 218
    :cond_e
    aget-object v0, v2, v0

    .line 219
    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_19

    return-object v4

    .line 222
    :cond_19
    iget v2, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgPos:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgPos:I

    .line 223
    const-string v2, "--"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    return-object v4

    .line 226
    :cond_27
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v1, :cond_4b

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    if-eq v1, v2, :cond_4b

    .line 227
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_48

    .line 228
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mCurArgData:Ljava/lang/String;

    const/4 p0, 0x0

    .line 229
    invoke-virtual {v0, p0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 231
    :cond_48
    iput-object v4, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mCurArgData:Ljava/lang/String;

    return-object v0

    .line 235
    :cond_4b
    iput-object v4, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mCurArgData:Ljava/lang/String;

    return-object v0

    .line 212
    :cond_4e
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgs:[Ljava/lang/String;

    iget p0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgPos:I

    sub-int/2addr p0, v1

    aget-object p0, v0, p0

    .line 213
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No argument expected after \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\""

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getOutPrintWriter()Ljava/io/PrintWriter;
    .registers 3

    .line 143
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    if-nez v0, :cond_f

    .line 144
    new-instance v0, Ljava/io/PrintWriter;

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getRawOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    .line 146
    :cond_f
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    return-object p0
.end method

.method public getRawErrorStream()Ljava/io/OutputStream;
    .registers 3

    .line 160
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mFileErr:Ljava/io/FileOutputStream;

    if-nez v0, :cond_d

    .line 161
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mErr:Ljava/io/FileDescriptor;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mFileErr:Ljava/io/FileOutputStream;

    .line 163
    :cond_d
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mFileErr:Ljava/io/FileOutputStream;

    return-object p0
.end method

.method public getRawOutputStream()Ljava/io/OutputStream;
    .registers 3

    .line 133
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mFileOut:Ljava/io/FileOutputStream;

    if-nez v0, :cond_d

    .line 134
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mOut:Ljava/io/FileDescriptor;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mFileOut:Ljava/io/FileOutputStream;

    .line 136
    :cond_d
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mFileOut:Ljava/io/FileOutputStream;

    return-object p0
.end method

.method public handleDefaultCommands(Ljava/lang/String;)I
    .registers 3

    if-eqz p1, :cond_21

    .line 301
    const-string v0, "help"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    const-string v0, "-h"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_21

    .line 304
    :cond_13
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    const-string v0, "Unknown command: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_24

    .line 302
    :cond_21
    :goto_21
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->onHelp()V

    :goto_24
    const/4 p0, -0x1

    return p0
.end method

.method public init(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;I)V
    .registers 7

    .line 58
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mTarget:Landroid/os/Binder;

    .line 59
    iput-object p2, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mIn:Ljava/io/FileDescriptor;

    .line 60
    iput-object p3, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mOut:Ljava/io/FileDescriptor;

    .line 61
    iput-object p4, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mErr:Ljava/io/FileDescriptor;

    .line 62
    iput-object p5, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgs:[Ljava/lang/String;

    const/4 p1, 0x0

    .line 63
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mCmd:Ljava/lang/String;

    .line 64
    iput p6, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mArgPos:I

    .line 65
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mCurArgData:Ljava/lang/String;

    .line 66
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mFileIn:Ljava/io/FileInputStream;

    .line 67
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mFileOut:Ljava/io/FileOutputStream;

    .line 68
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mFileErr:Ljava/io/FileOutputStream;

    .line 69
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mOutPrintWriter:Ljava/io/PrintWriter;

    .line 70
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mErrPrintWriter:Ljava/io/PrintWriter;

    .line 71
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->mInputStream:Ljava/io/InputStream;

    return-void
.end method

.method public abstract onCommand(Ljava/lang/String;)I
.end method

.method public abstract onHelp()V
.end method
