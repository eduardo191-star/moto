.class public final synthetic Lcom/motorola/server/security/securevault/FeatureAvailablePolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;ILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;

    iput p2, p0, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;

    iget v1, p0, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy$$ExternalSyntheticLambda0;->f$1:I

    iget-object p0, p0, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;->$r8$lambda$94WPW4o2ZHf6PycYOYBcJjmaN2A(Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;ILjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
