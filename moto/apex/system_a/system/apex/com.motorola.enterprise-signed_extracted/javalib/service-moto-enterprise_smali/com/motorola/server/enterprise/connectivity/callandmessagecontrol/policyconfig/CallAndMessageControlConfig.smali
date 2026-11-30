.class public Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;
.super Ljava/lang/Object;
.source "CallAndMessageControlConfig.java"

# interfaces
.implements Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;


# instance fields
.field private final mNumbersToBlock:Ljava/util/List;

.field private final mNumbersToExcept:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$8auOzgQg-JJr_w27bklNN1UjRvg(Ljava/util/List;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->lambda$serialize$1(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$r5by2YKEim6CEdwQNRKEkhlucY0(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->lambda$fromSerializedConfig$0(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .registers 3

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->mNumbersToBlock:Ljava/util/List;

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->mNumbersToExcept:Ljava/util/List;

    return-void
.end method

.method public static fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;
    .registers 3

    .line 35
    invoke-static {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;

    move-result-object p0

    .line 37
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 38
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-nez v0, :cond_16

    .line 41
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_16
    if-nez p0, :cond_1c

    .line 45
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    .line 48
    :cond_1c
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    invoke-direct {v1, v0, p0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object v1
.end method

.method public static fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;
    .registers 4

    .line 52
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3f

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_3f

    :cond_f
    const/4 v1, -0x1

    .line 56
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig$$ExternalSyntheticLambda0;-><init>()V

    .line 57
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 60
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 62
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x1

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object v0

    .line 53
    :cond_3f
    :goto_3f
    new-instance p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method

.method private static synthetic lambda$fromSerializedConfig$0(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 57
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    goto :goto_1f

    .line 59
    :cond_b
    const-string v0, ","

    .line 58
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 59
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    :goto_1f
    return-object p0
.end method

.method private static synthetic lambda$serialize$1(Ljava/util/List;)Ljava/lang/String;
    .registers 2

    .line 75
    const-string v0, ","

    invoke-static {v0, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getNumbersToBlock()Ljava/util/List;
    .registers 1

    .line 66
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->mNumbersToBlock:Ljava/util/List;

    return-object p0
.end method

.method public getNumbersToExcept()Ljava/util/List;
    .registers 1

    .line 70
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->mNumbersToExcept:Ljava/util/List;

    return-object p0
.end method

.method public serialize()Ljava/lang/String;
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->mNumbersToBlock:Ljava/util/List;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->mNumbersToExcept:Ljava/util/List;

    invoke-static {v0, p0}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig$$ExternalSyntheticLambda1;-><init>()V

    .line 75
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v0, ":"

    .line 76
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "numbersToBlock: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->mNumbersToBlock:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nnumbersToExcept: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->mNumbersToExcept:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
