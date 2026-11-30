.class public final synthetic Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;

    check-cast p1, Ljava/net/Proxy;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->$r8$lambda$WU8bpg9pF91Rae4qVyP3Twnhf4Q(Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;Ljava/net/Proxy;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
