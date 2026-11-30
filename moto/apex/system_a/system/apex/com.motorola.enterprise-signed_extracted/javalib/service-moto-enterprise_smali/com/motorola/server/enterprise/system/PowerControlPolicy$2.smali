.class Lcom/motorola/server/enterprise/system/PowerControlPolicy$2;
.super Landroid/database/ContentObserver;
.source "PowerControlPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/system/PowerControlPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/system/PowerControlPolicy;Landroid/os/Handler;)V
    .registers 3

    .line 199
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy$2;->this$0:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 202
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy$2;->this$0:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->-$$Nest$mverifyAutoPowerOffPolicy(Lcom/motorola/server/enterprise/system/PowerControlPolicy;)V

    return-void
.end method
