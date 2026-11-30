.class Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy$1;
.super Landroid/database/ContentObserver;
.source "ProtectedLockScreenPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;Landroid/os/Handler;)V
    .registers 3

    .line 55
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    .line 58
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ContentObserver, onChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->-$$Nest$mslogd(Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;Ljava/lang/String;)V

    .line 59
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->-$$Nest$mgetData(Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iget p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mProtectedLockScreenState:I

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->-$$Nest$mupdateProtectedLockScreenOnContentProvider(Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;I)V

    return-void
.end method
