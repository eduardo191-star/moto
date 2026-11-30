.class public final synthetic Lcom/motorola/server/security/securevault/BasePolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Consumer;

.field public final synthetic f$1:Lcom/motorola/server/security/securevault/BasePolicy;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Consumer;Lcom/motorola/server/security/securevault/BasePolicy;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/BasePolicy$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Consumer;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/BasePolicy$$ExternalSyntheticLambda0;->f$1:Lcom/motorola/server/security/securevault/BasePolicy;

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/BasePolicy$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Consumer;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/BasePolicy$$ExternalSyntheticLambda0;->f$1:Lcom/motorola/server/security/securevault/BasePolicy;

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/BasePolicy;->$r8$lambda$ZENH4ZBexXO0eKBMEn4HB46MSvo(Ljava/util/function/Consumer;Lcom/motorola/server/security/securevault/BasePolicy;)V

    return-void
.end method
