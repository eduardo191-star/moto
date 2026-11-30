.class Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1$1;
.super Ljava/lang/Object;
.source "FailedActivityStartPolicy.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic this$1:Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1$1;->this$1:Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    if-eqz p1, :cond_5

    .line 61
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_5
    return-void
.end method
