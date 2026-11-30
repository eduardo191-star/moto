.class Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy$1;
.super Ljava/lang/Object;
.source "DomainAccountsControlPolicy.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;)V
    .registers 2

    .line 184
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 187
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;

    invoke-static {v0}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p0

    .line 188
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDomainAccountsControlToastString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    .line 187
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 189
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
