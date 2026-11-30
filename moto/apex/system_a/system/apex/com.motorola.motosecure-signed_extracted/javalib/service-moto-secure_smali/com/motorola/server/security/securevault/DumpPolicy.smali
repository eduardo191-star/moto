.class Lcom/motorola/server/security/securevault/DumpPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "DumpPolicy.java"


# direct methods
.method public static synthetic $r8$lambda$5lY8FDi6qWlb01fyZXAb4EA2IhM(Lcom/motorola/server/security/securevault/DumpPolicy;Landroid/util/IndentingPrintWriter;Landroid/os/Bundle;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/DumpPolicy;->lambda$dumpBundle$0(Landroid/util/IndentingPrintWriter;Landroid/os/Bundle;)V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private dumpBundle(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 8

    .line 34
    const-string v0, "\n"

    new-instance v1, Landroid/util/IndentingPrintWriter;

    const-string v2, "  "

    invoke-direct {v1, p4, v2}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 35
    :try_start_9
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Service version: "

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 36
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 37
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 39
    invoke-static {p2}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance p2, Lcom/motorola/server/security/securevault/DumpPolicy$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v1}, Lcom/motorola/server/security/securevault/DumpPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/DumpPolicy;Landroid/util/IndentingPrintWriter;)V

    invoke-virtual {p1, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 40
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 41
    invoke-virtual {v1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V
    :try_end_44
    .catchall {:try_start_9 .. :try_end_44} :catchall_48

    .line 42
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->close()V

    return-void

    :catchall_48
    move-exception p0

    .line 34
    :try_start_49
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_4d

    goto :goto_51

    :catchall_4d
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_51
    throw p0
.end method

.method private synthetic lambda$dumpBundle$0(Landroid/util/IndentingPrintWriter;Landroid/os/Bundle;)V
    .registers 3

    .line 39
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/DumpPolicy;->printBundle(Landroid/util/IndentingPrintWriter;Landroid/os/Bundle;)V

    return-void
.end method

.method private printBundle(Landroid/util/IndentingPrintWriter;Landroid/os/Bundle;)V
    .registers 6

    .line 46
    invoke-virtual {p2}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 47
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 48
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", Value: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    goto :goto_8

    :cond_30
    return-void
.end method


# virtual methods
.method public dumpAllInfo(Landroid/os/Bundle;Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 5

    .line 29
    invoke-virtual {p0, p1, p3, p4}, Lcom/motorola/server/security/securevault/DumpPolicy;->dumpCheckin(Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V

    .line 30
    invoke-virtual {p0, p2, p3, p4}, Lcom/motorola/server/security/securevault/DumpPolicy;->dumpFeatures(Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V

    return-void
.end method

.method public dumpCheckin(Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 5

    .line 25
    const-string v0, "Checkin values: "

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/motorola/server/security/securevault/DumpPolicy;->dumpBundle(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V

    return-void
.end method

.method public dumpFeatures(Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 5

    .line 21
    const-string v0, "Features values: "

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/motorola/server/security/securevault/DumpPolicy;->dumpBundle(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Ljava/io/PrintWriter;)V

    return-void
.end method
