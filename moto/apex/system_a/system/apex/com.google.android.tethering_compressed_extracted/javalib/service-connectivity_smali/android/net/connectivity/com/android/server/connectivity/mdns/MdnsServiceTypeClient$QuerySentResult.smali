.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;
.super Ljava/lang/Object;
.source "MdnsServiceTypeClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "QuerySentResult"
.end annotation


# instance fields
.field private final queriedBaseType:Z

.field private final queriedSubtypes:Ljava/util/List;

.field private final resolvedServices:Ljava/util/Collection;

.field private final taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

.field private final transactionId:I


# direct methods
.method static bridge synthetic -$$Nest$fgetqueriedBaseType(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->queriedBaseType:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetqueriedSubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->queriedSubtypes:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetresolvedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Ljava/util/Collection;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->resolvedServices:Ljava/util/Collection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettaskArgs(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettransactionId(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->transactionId:I

    return p0
.end method

.method constructor <init>(ILjava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;ZLjava/util/Collection;)V
    .registers 8

    .line 1054
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1047
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->queriedSubtypes:Ljava/util/List;

    .line 1050
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->resolvedServices:Ljava/util/Collection;

    .line 1055
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->transactionId:I

    .line 1056
    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1057
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    .line 1058
    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->queriedBaseType:Z

    .line 1059
    invoke-interface {v1, p5}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public static createFailedQueryResult(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;
    .registers 7

    .line 1073
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    .line 1074
    sget-object v5, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v1, -0x1

    move-object v3, p0

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;-><init>(ILjava/util/List;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;ZLjava/util/Collection;)V

    return-object v0
.end method
