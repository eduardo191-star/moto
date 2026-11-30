.class Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;
.super Ljava/lang/Exception;
.source "TaskOriginException.java"


# direct methods
.method constructor blacklist <init>()V
    .registers 2

    .line 14
    const-string v0, "vvv This is where the task was posted. vvv"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 15
    return-void
.end method
