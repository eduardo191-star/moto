.class public final synthetic Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/SharePolicy;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/SharePolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda11;->f$0:Lcom/motorola/server/security/securevault/SharePolicy;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/SharePolicy$$ExternalSyntheticLambda11;->f$0:Lcom/motorola/server/security/securevault/SharePolicy;

    check-cast p1, Landroid/content/pm/ResolveInfo;

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/SharePolicy;->$r8$lambda$1ynRldqUVmMYZ8sXRMBnjvbfdrA(Lcom/motorola/server/security/securevault/SharePolicy;Landroid/content/pm/ResolveInfo;)Z

    move-result p0

    return p0
.end method
