.class public final synthetic Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/LockPolicy;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/LockPolicy;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda4;->f$0:Lcom/motorola/server/security/securevault/LockPolicy;

    iput p2, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda4;->f$1:I

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda4;->f$0:Lcom/motorola/server/security/securevault/LockPolicy;

    iget p0, p0, Lcom/motorola/server/security/securevault/LockPolicy$$ExternalSyntheticLambda4;->f$1:I

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy;->$r8$lambda$UvZDf2-3RIEaT08qn79j_3hxnsY(Lcom/motorola/server/security/securevault/LockPolicy;I)V

    return-void
.end method
