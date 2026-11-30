.class public Lcom/ape/smartlab/tracker/SmartLabEvent;
.super Ljava/lang/Object;
.source "SmartLabEvent.java"


# direct methods
.method public constructor blacklist <init>(I)V
    .registers 4
    .param p1, "eventId"    # I

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The system is not support, can not track event, eventId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmartLab"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    return-void
.end method

.method public static blacklist isSupport()Z
    .registers 1

    .line 21
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public blacklist apply(Landroid/content/Context;)Z
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 49
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist needSysLog()Lcom/ape/smartlab/tracker/SmartLabEvent;
    .registers 1

    .line 53
    return-object p0
.end method

.method public blacklist put(Ljava/lang/String;D)Lcom/ape/smartlab/tracker/SmartLabEvent;
    .registers 4
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # D

    .line 45
    return-object p0
.end method

.method public blacklist put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;
    .registers 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # I

    .line 37
    return-object p0
.end method

.method public blacklist put(Ljava/lang/String;J)Lcom/ape/smartlab/tracker/SmartLabEvent;
    .registers 4
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # J

    .line 41
    return-object p0
.end method

.method public blacklist put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;
    .registers 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 29
    return-object p0
.end method

.method public blacklist put(Ljava/lang/String;Z)Lcom/ape/smartlab/tracker/SmartLabEvent;
    .registers 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Z

    .line 33
    return-object p0
.end method
