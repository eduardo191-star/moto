.class Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;
.super Ljava/lang/Object;
.source "ConcreteClientModeManager.java"


# instance fields
.field private final mClientModeImpls:Ljava/util/ArrayDeque;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 625
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 628
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;->mClientModeImpls:Ljava/util/ArrayDeque;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;-><init>()V

    return-void
.end method


# virtual methods
.method dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 643
    const-string v0, "Dump of ConcreteClientModeManager.Graveyard"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 644
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Stopped ClientModeImpls: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;->mClientModeImpls:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " total"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 645
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;->mClientModeImpls:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_27
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeImpl;

    .line 646
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/ClientModeImpl;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_27

    .line 648
    :cond_37
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method hasAllClientModeImplsQuit()Z
    .registers 2

    .line 652
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;->mClientModeImpls:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeImpl;

    .line 653
    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->hasQuit()Z

    move-result v0

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_1a
    const/4 p0, 0x1

    return p0
.end method

.method inter(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 4

    .line 635
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;->mClientModeImpls:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_e

    .line 636
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;->mClientModeImpls:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 638
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;->mClientModeImpls:Ljava/util/ArrayDeque;

    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    return-void
.end method
