.class Lcom/android/server/wifi/ActiveModeWarden$Graveyard;
.super Ljava/lang/Object;
.source "ActiveModeWarden.java"


# instance fields
.field private final mClientModeManagers:Ljava/util/ArrayDeque;

.field private final mSoftApManagers:Ljava/util/ArrayDeque;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 390
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 393
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mClientModeManagers:Ljava/util/ArrayDeque;

    .line 395
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mSoftApManagers:Ljava/util/ArrayDeque;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ActiveModeWarden-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;-><init>()V

    return-void
.end method


# virtual methods
.method dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 421
    const-string v0, "Dump of ActiveModeWarden.Graveyard"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 422
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Stopped ClientModeManagers: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mClientModeManagers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " total"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 423
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mClientModeManagers:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_27
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 424
    invoke-virtual {v2, p1, p2, p3}, Lcom/android/server/wifi/ConcreteClientModeManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_27

    .line 426
    :cond_37
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Stopped SoftApManagers: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mSoftApManagers:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 427
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mSoftApManagers:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_57
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/SoftApManager;

    .line 428
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/SoftApManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_57

    .line 430
    :cond_67
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method inter(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 4

    .line 402
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mClientModeManagers:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_e

    .line 403
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mClientModeManagers:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 405
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mClientModeManagers:Ljava/util/ArrayDeque;

    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    return-void
.end method

.method inter(Lcom/android/server/wifi/SoftApManager;)V
    .registers 4

    .line 413
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mSoftApManagers:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_e

    .line 414
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mSoftApManagers:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 416
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->mSoftApManagers:Ljava/util/ArrayDeque;

    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    return-void
.end method
