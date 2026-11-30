.class Lcom/android/server/wifi/WifiNative$IfaceManager;
.super Ljava/lang/Object;
.source "WifiNative.java"


# instance fields
.field private mIfaces:Ljava/util/HashMap;

.field private mNextId:I

.field private mVerboseLoggingEnabled:Z


# direct methods
.method static bridge synthetic -$$Nest$mallocateIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->allocateIface(I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfindAllStaIfaceNames(Lcom/android/server/wifi/WifiNative$IfaceManager;)Ljava/util/Set;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->findAllStaIfaceNames()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->getIface(I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->getIface(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetIfaceIdIter(Lcom/android/server/wifi/WifiNative$IfaceManager;)Ljava/util/Iterator;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->getIfaceIdIter()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhasAnyApIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->hasAnyApIface()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhasAnyIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->hasAnyIface()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhasAnyP2pIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->hasAnyP2pIface()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhasAnyStaIfaceForConnectivity(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->hasAnyStaIfaceForConnectivity()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhasAnyStaIfaceForScan(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->hasAnyStaIfaceForScan()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mremoveIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->removeIface(I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .registers 2

    .line 547
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 551
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 552
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNative-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;-><init>()V

    return-void
.end method

.method private allocateIface(I)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 4

    .line 560
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_21

    .line 561
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IfaceManager#allocateIface: type="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", pre-map="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 563
    :cond_21
    new-instance v0, Lcom/android/server/wifi/WifiNative$Iface;

    iget v1, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mNextId:I

    invoke-direct {v0, v1, p1}, Lcom/android/server/wifi/WifiNative$Iface;-><init>(II)V

    .line 564
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    iget v1, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mNextId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 565
    iget p1, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mNextId:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mNextId:I

    return-object v0
.end method

.method private findAllStaIfaceNames()Ljava/util/Set;
    .registers 5

    .line 633
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 634
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNative$Iface;

    .line 635
    iget v2, v1, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_23

    const/4 v3, 0x2

    if-ne v2, v3, :cond_f

    .line 637
    :cond_23
    iget-object v1, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_29
    return-object v0
.end method

.method private getIface(I)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 2

    .line 579
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNative$Iface;

    return-object p0
.end method

.method private getIface(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 4

    .line 584
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNative$Iface;

    .line 585
    iget-object v1, v0, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    return-object v0

    :cond_1f
    const/4 p0, 0x0

    return-object p0
.end method

.method private getIfaceIdIter()Ljava/util/Iterator;
    .registers 1

    .line 594
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method private hasAnyApIface()Z
    .registers 2

    const/4 v0, 0x0

    .line 629
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->hasAnyIfaceOfType(I)Z

    move-result p0

    return p0
.end method

.method private hasAnyIface()Z
    .registers 1

    .line 599
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private hasAnyIfaceOfType(I)Z
    .registers 3

    .line 604
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNative$Iface;

    .line 605
    iget v0, v0, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    if-ne v0, p1, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method private hasAnyP2pIface()Z
    .registers 2

    const/4 v0, 0x3

    .line 614
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->hasAnyIfaceOfType(I)Z

    move-result p0

    return p0
.end method

.method private hasAnyStaIfaceForConnectivity()Z
    .registers 2

    const/4 v0, 0x1

    .line 619
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->hasAnyIfaceOfType(I)Z

    move-result p0

    return p0
.end method

.method private hasAnyStaIfaceForScan()Z
    .registers 2

    const/4 v0, 0x2

    .line 624
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->hasAnyIfaceOfType(I)Z

    move-result p0

    return p0
.end method

.method private removeIface(I)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 4

    .line 571
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_21

    .line 572
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IfaceManager#removeIface: id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", pre-map="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    :cond_21
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNative$Iface;

    return-object p0
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 555
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public removeExistingIface(I)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 5

    .line 655
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNative"

    if-eqz v0, :cond_21

    .line 656
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "IfaceManager#removeExistingIface: newIfaceId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", pre-map="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    :cond_21
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_2f

    .line 662
    const-string v0, "More than 1 existing interface found"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    :cond_2f
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 665
    :cond_3a
    :goto_3a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 666
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 667
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v2, p1, :cond_3a

    .line 668
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNative$Iface;

    .line 669
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_3a

    :cond_5c
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 677
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$IfaceManager;->mIfaces:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
