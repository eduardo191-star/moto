.class public final synthetic Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/LockPolicy;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/LockPolicy;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda10;->f$0:Lcom/motorola/server/security/securevault/LockPolicy;

    iput-boolean p2, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda10;->f$1:Z

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda10;->f$0:Lcom/motorola/server/security/securevault/LockPolicy;

    iget-boolean p0, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda10;->f$1:Z

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy;->$r8$lambda$suCB3e8N9UN7U1vxSSB6lkDFjVA(Lcom/motorola/server/security/securevault/LockPolicy;Z)V

    return-void
.end method
