.class Lcom/motorola/server/security/securevault/LockPolicy$3;
.super Ljava/lang/Object;
.source "LockPolicy.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/securevault/LockPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/securevault/LockPolicy;)V
    .registers 2

    .line 317
    iput-object p1, p0, Lcom/motorola/server/security/securevault/LockPolicy$3;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 320
    iget-object p0, p0, Lcom/motorola/server/security/securevault/LockPolicy$3;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {p0}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$mupdateImmediateLock(Lcom/motorola/server/security/securevault/LockPolicy;)V

    return-void
.end method
