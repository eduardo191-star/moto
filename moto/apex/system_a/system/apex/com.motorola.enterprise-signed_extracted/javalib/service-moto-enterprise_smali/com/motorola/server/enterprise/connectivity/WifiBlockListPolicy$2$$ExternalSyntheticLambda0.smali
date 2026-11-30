.class public final synthetic Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;

.field public final synthetic f$1:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;

    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    invoke-static {v0, p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;->$r8$lambda$3wa_Tf1nhnB4CJuT21179rT12Mo(Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;Landroid/content/Intent;)V

    return-void
.end method
