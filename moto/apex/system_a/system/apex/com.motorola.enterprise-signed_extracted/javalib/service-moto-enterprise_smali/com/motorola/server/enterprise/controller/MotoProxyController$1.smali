.class Lcom/motorola/server/enterprise/controller/MotoProxyController$1;
.super Ljava/lang/Object;
.source "MotoProxyController.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/controller/MotoProxyController;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/controller/MotoProxyController;)V
    .registers 2

    .line 197
    iput-object p1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$1;->this$0:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 200
    iget-object v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$1;->this$0:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    new-instance v1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;

    iget-object v2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$1;->this$0:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-static {v2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/controller/MotoProxyController;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$1;->this$0:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-static {v3}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/controller/MotoProxyController;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    invoke-static {v0, v1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$fputmMotoProxySocketServer(Lcom/motorola/server/enterprise/controller/MotoProxyController;Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;)V

    .line 201
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$1;->this$0:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-static {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$fgetmMotoProxySocketServer(Lcom/motorola/server/enterprise/controller/MotoProxyController;)Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->startServer()V

    return-void
.end method
