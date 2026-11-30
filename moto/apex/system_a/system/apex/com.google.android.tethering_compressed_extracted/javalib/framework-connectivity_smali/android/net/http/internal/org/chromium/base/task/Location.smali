.class public Landroid/net/http/internal/org/chromium/base/task/Location;
.super Ljava/lang/Object;
.source "Location.java"


# instance fields
.field public final blacklist fileName:Ljava/lang/String;

.field public final blacklist functionName:Ljava/lang/String;

.field public final blacklist lineNumber:I


# direct methods
.method constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "functionName"    # Ljava/lang/String;
    .param p3, "lineNumber"    # I

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/task/Location;->fileName:Ljava/lang/String;

    .line 30
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/base/task/Location;->functionName:Ljava/lang/String;

    .line 31
    iput p3, p0, Landroid/net/http/internal/org/chromium/base/task/Location;->lineNumber:I

    .line 32
    return-void
.end method

.method public static blacklist from(Ljava/lang/String;Ljava/lang/String;I)Landroid/net/http/internal/org/chromium/base/task/Location;
    .registers 4
    .param p0, "fileName"    # Ljava/lang/String;
    .param p1, "functionName"    # Ljava/lang/String;
    .param p2, "lineNumber"    # I

    .line 35
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->enabled()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->enabled()Z

    move-result v0

    if-nez v0, :cond_e

    .line 36
    const/4 v0, 0x0

    return-object v0

    .line 39
    :cond_e
    new-instance v0, Landroid/net/http/internal/org/chromium/base/task/Location;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/task/Location;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 47
    instance-of v0, p1, Landroid/net/http/internal/org/chromium/base/task/Location;

    if-eqz v0, :cond_23

    .line 44
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/org/chromium/base/task/Location;

    .local v0, "other":Landroid/net/http/internal/org/chromium/base/task/Location;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/Location;->fileName:Ljava/lang/String;

    iget-object v2, v0, Landroid/net/http/internal/org/chromium/base/task/Location;->fileName:Ljava/lang/String;

    .line 45
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/Location;->functionName:Ljava/lang/String;

    iget-object v2, v0, Landroid/net/http/internal/org/chromium/base/task/Location;->functionName:Ljava/lang/String;

    .line 46
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    iget v1, p0, Landroid/net/http/internal/org/chromium/base/task/Location;->lineNumber:I

    iget v2, v0, Landroid/net/http/internal/org/chromium/base/task/Location;->lineNumber:I

    if-ne v1, v2, :cond_23

    const/4 v1, 0x1

    goto :goto_24

    .end local v0    # "other":Landroid/net/http/internal/org/chromium/base/task/Location;
    :cond_23
    const/4 v1, 0x0

    .line 44
    :goto_24
    return v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/Location;->fileName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/http/internal/org/chromium/base/task/Location;->lineNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/Location;->functionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
