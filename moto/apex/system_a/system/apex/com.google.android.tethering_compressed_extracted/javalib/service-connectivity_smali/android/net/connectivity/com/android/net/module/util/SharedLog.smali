.class public Landroid/net/connectivity/com/android/net/module/util/SharedLog;
.super Ljava/lang/Object;
.source "SharedLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;,
        Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;
    }
.end annotation


# instance fields
.field private final mComponent:Ljava/lang/String;

.field private final mLocalLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;

.field private final mTag:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .registers 4

    .line 68
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;-><init>(I)V

    invoke-direct {p0, v0, p2, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mLocalLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;

    .line 73
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    .line 74
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mComponent:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/16 v0, 0x1f4

    .line 64
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method private isRootLogInstance()Z
    .registers 2

    .line 248
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mComponent:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mComponent:Ljava/lang/String;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    return p0

    :cond_15
    :goto_15
    const/4 p0, 0x1

    return p0
.end method

.method private logLine(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 238
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, " "

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 239
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->isRootLogInstance()Z

    move-result v1

    if-nez v1, :cond_25

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mComponent:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 240
    :cond_25
    sget-object p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->NONE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    if-eq p1, p0, :cond_30

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 241
    :cond_30
    invoke-virtual {v0, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private record(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 232
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->logLine(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 233
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mLocalLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;->append(Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public e(Ljava/lang/String;)V
    .registers 4

    .line 129
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->ERROR:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->record(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 6

    if-nez p2, :cond_6

    .line 140
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void

    .line 143
    :cond_6
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->ERROR:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->record(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 4

    .line 85
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->isRootLogInstance()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mComponent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 88
    :cond_1c
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mLocalLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    invoke-direct {v0, v1, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .registers 1

    .line 78
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method public i(Ljava/lang/String;)V
    .registers 4

    .line 152
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->NONE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->record(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public log(Ljava/lang/String;)V
    .registers 3

    .line 209
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->NONE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->record(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public reverseDump(Ljava/io/PrintWriter;)V
    .registers 2

    .line 106
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mLocalLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;->reverseDump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public v(Ljava/lang/String;)V
    .registers 4

    .line 170
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->VERBOSE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->record(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public w(Ljava/lang/String;)V
    .registers 4

    .line 161
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->WARN:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->record(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public wtf(Ljava/lang/String;)V
    .registers 4

    .line 180
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->TERRIBLE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->record(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public wtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 6

    if-nez p2, :cond_6

    .line 192
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void

    .line 195
    :cond_6
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->mTag:Ljava/lang/String;

    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;->TERRIBLE:Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->record(Landroid/net/connectivity/com/android/net/module/util/SharedLog$Category;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
