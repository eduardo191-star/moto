.class Ljava/lang/StackFrameInfo;
.super Ljava/lang/Object;
.source "StackFrameInfo.java"

# interfaces
.implements Ljava/lang/StackWalker$StackFrame;


# instance fields
.field private blacklist bci:I

.field private blacklist declaringClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private blacklist fileName:Ljava/lang/String;

.field private blacklist lineNumber:I

.field private blacklist methodName:Ljava/lang/String;

.field private blacklist methodType:Ljava/lang/invoke/MethodType;

.field private final blacklist retainClassRef:Z

.field private volatile blacklist ste:Ljava/lang/StackTraceElement;


# direct methods
.method constructor blacklist <init>(Ljava/lang/StackWalker;)V
    .registers 3
    .param p1, "walker"    # Ljava/lang/StackWalker;

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iget-boolean v0, p1, Ljava/lang/StackWalker;->retainClassRef:Z

    iput-boolean v0, p0, Ljava/lang/StackFrameInfo;->retainClassRef:Z

    .line 64
    return-void
.end method

.method constructor blacklist <init>(Z)V
    .registers 2
    .param p1, "retainClassRef"    # Z

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-boolean p1, p0, Ljava/lang/StackFrameInfo;->retainClassRef:Z

    .line 69
    return-void
.end method

.method private blacklist ensureRetainClassRefEnabled()V
    .registers 3

    .line 176
    iget-boolean v0, p0, Ljava/lang/StackFrameInfo;->retainClassRef:Z

    if-eqz v0, :cond_5

    .line 179
    return-void

    .line 177
    :cond_5
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "No access to RETAIN_CLASS_REFERENCE"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method blacklist declaringClass()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Ljava/lang/StackFrameInfo;->declaringClass:Ljava/lang/Class;

    return-object v0
.end method

.method public whitelist test-api getByteCodeIndex()I
    .registers 2

    .line 118
    invoke-virtual {p0}, Ljava/lang/StackFrameInfo;->isNativeMethod()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 119
    const/4 v0, -0x1

    return v0

    .line 121
    :cond_8
    iget v0, p0, Ljava/lang/StackFrameInfo;->bci:I

    return v0
.end method

.method public whitelist test-api getClassName()Ljava/lang/String;
    .registers 2

    .line 84
    invoke-virtual {p0}, Ljava/lang/StackFrameInfo;->declaringClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getDeclaringClass()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Ljava/lang/StackFrameInfo;->ensureRetainClassRefEnabled()V

    .line 90
    invoke-virtual {p0}, Ljava/lang/StackFrameInfo;->declaringClass()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getDescriptor()Ljava/lang/String;
    .registers 2

    .line 112
    iget-object v0, p0, Ljava/lang/StackFrameInfo;->methodType:Ljava/lang/invoke/MethodType;

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->toMethodDescriptorString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getFileName()Ljava/lang/String;
    .registers 2

    .line 128
    iget-object v0, p0, Ljava/lang/StackFrameInfo;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api getLineNumber()I
    .registers 2

    .line 134
    invoke-virtual {p0}, Ljava/lang/StackFrameInfo;->isNativeMethod()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 135
    const/4 v0, -0x2

    return v0

    .line 139
    :cond_8
    iget v0, p0, Ljava/lang/StackFrameInfo;->lineNumber:I

    return v0
.end method

.method public whitelist test-api getMethodName()Ljava/lang/String;
    .registers 2

    .line 97
    iget-object v0, p0, Ljava/lang/StackFrameInfo;->methodName:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api getMethodType()Ljava/lang/invoke/MethodType;
    .registers 2

    .line 102
    invoke-direct {p0}, Ljava/lang/StackFrameInfo;->ensureRetainClassRefEnabled()V

    .line 105
    iget-object v0, p0, Ljava/lang/StackFrameInfo;->methodType:Ljava/lang/invoke/MethodType;

    return-object v0
.end method

.method public whitelist test-api isNativeMethod()Z
    .registers 3

    .line 148
    iget v0, p0, Ljava/lang/StackFrameInfo;->lineNumber:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public whitelist test-api toStackTraceElement()Ljava/lang/StackTraceElement;
    .registers 3

    .line 163
    iget-object v0, p0, Ljava/lang/StackFrameInfo;->ste:Ljava/lang/StackTraceElement;

    .line 164
    .local v0, "s":Ljava/lang/StackTraceElement;
    if-nez v0, :cond_18

    .line 165
    monitor-enter p0

    .line 166
    :try_start_5
    iget-object v1, p0, Ljava/lang/StackFrameInfo;->ste:Ljava/lang/StackTraceElement;

    move-object v0, v1

    .line 167
    if-nez v0, :cond_14

    .line 168
    invoke-static {p0}, Ljava/lang/StackTraceElement;->of(Ljava/lang/StackFrameInfo;)Ljava/lang/StackTraceElement;

    move-result-object v1

    move-object v0, v1

    iput-object v1, p0, Ljava/lang/StackFrameInfo;->ste:Ljava/lang/StackTraceElement;

    goto :goto_14

    .line 170
    :catchall_12
    move-exception v1

    goto :goto_16

    :cond_14
    :goto_14
    monitor-exit p0

    goto :goto_18

    :goto_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_12

    throw v1

    .line 172
    :cond_18
    :goto_18
    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 158
    invoke-virtual {p0}, Ljava/lang/StackFrameInfo;->toStackTraceElement()Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
