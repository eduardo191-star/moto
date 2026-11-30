.class public final synthetic Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda45;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$ExceptionAwareSupplier;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda45;->f$0:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

    iput-object p2, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda45;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda45;->f$0:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

    iget-object p0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda45;->f$1:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->$r8$lambda$CdZAJt0Ai6IpYpK8Xi5Ld2lpsRU(Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
