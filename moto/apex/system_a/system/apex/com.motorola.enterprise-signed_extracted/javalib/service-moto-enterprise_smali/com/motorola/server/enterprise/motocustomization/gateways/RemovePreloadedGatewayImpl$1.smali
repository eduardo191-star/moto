.class Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl$1;
.super Landroid/content/pm/IPackageDeleteObserver$Stub;
.source "RemovePreloadedGatewayImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl$1;->this$0:Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;

    invoke-direct {p0}, Landroid/content/pm/IPackageDeleteObserver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public packageDeleted(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x1

    if-ne p2, v0, :cond_21

    .line 61
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl$1;->this$0:Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->-$$Nest$fputmIsPackagedRemoved(Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;Z)V

    .line 62
    invoke-static {}, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Successfully deleted package "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3f

    .line 65
    :cond_21
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl$1;->this$0:Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;

    const/4 p2, 0x0

    invoke-static {p0, p2}, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->-$$Nest$fputmIsPackagedRemoved(Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;Z)V

    .line 66
    invoke-static {}, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Failed to delete package "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3f
    return-void
.end method
