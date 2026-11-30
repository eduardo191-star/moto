.class public final synthetic Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/LockPolicy;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/LockPolicy;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/security/securevault/LockPolicy;

    iput-wide p2, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda1;->f$1:J

    return-void
.end method


# virtual methods
.method public final call(Landroid/content/Context;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/security/securevault/LockPolicy;

    iget-wide v1, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda1;->f$1:J

    invoke-static {v0, v1, v2, p1}, Lcom/motorola/server/security/securevault/LockPolicy;->$r8$lambda$HA2S8sZw2BP2jcCgfXVzUBmkZGA(Lcom/motorola/server/security/securevault/LockPolicy;JLandroid/content/Context;)V

    return-void
.end method
