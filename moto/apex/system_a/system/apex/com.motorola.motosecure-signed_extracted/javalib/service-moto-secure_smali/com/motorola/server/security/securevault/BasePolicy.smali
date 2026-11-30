.class abstract Lcom/motorola/server/security/securevault/BasePolicy;
.super Ljava/lang/Object;
.source "BasePolicy.java"


# static fields
.field private static observers:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$ZENH4ZBexXO0eKBMEn4HB46MSvo(Ljava/util/function/Consumer;Lcom/motorola/server/security/securevault/BasePolicy;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->lambda$forAllPolicies$0(Ljava/util/function/Consumer;Lcom/motorola/server/security/securevault/BasePolicy;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 22
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/motorola/server/security/securevault/BasePolicy;->observers:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    sget-object v0, Lcom/motorola/server/security/securevault/BasePolicy;->observers:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static synthetic lambda$forAllPolicies$0(Ljava/util/function/Consumer;Lcom/motorola/server/security/securevault/BasePolicy;)V
    .registers 2

    .line 39
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected forAllPolicies(Ljava/util/function/Consumer;)V
    .registers 4

    .line 37
    sget-object p0, Lcom/motorola/server/security/securevault/BasePolicy;->observers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/security/securevault/BasePolicy;

    .line 38
    new-instance v1, Lcom/motorola/server/security/securevault/BasePolicy$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, v0}, Lcom/motorola/server/security/securevault/BasePolicy$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;Lcom/motorola/server/security/securevault/BasePolicy;)V

    invoke-static {v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    goto :goto_6

    :cond_1b
    return-void
.end method

.method protected getInjector()Lcom/motorola/server/security/securevault/Injector;
    .registers 1

    .line 29
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    return-object p0
.end method

.method protected onProfileCreated(I)V
    .registers 2

    .line 0
    return-void
.end method

.method protected onProfileRemoved()V
    .registers 1

    .line 0
    return-void
.end method

.method protected slogd(Ljava/lang/String;)V
    .registers 2

    .line 33
    invoke-static {p1}, Lcom/motorola/server/security/securevault/utils/Utils;->slogd(Ljava/lang/String;)V

    return-void
.end method
