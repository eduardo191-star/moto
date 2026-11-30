.class public final synthetic Landroid/app/appsearch/EnterpriseGlobalSearchSession$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic blacklist f$0:Ljava/util/function/Consumer;

.field public synthetic blacklist f$1:Landroid/app/appsearch/EnterpriseGlobalSearchSession;


# virtual methods
.method public final whitelist test-api accept(Ljava/lang/Object;)V
    .registers 3

    .line 1
    iget-object v0, p0, Landroid/app/appsearch/EnterpriseGlobalSearchSession$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Consumer;

    .line 2
    .line 3
    iget-object p0, p0, Landroid/app/appsearch/EnterpriseGlobalSearchSession$$ExternalSyntheticLambda0;->f$1:Landroid/app/appsearch/EnterpriseGlobalSearchSession;

    .line 4
    .line 5
    check-cast p1, Landroid/app/appsearch/AppSearchResult;

    .line 6
    .line 7
    invoke-static {v0, p0, p1}, Landroid/app/appsearch/EnterpriseGlobalSearchSession;->$r8$lambda$t3IIZ8MJUP0UCQLIAq_IGKydjVE(Ljava/util/function/Consumer;Landroid/app/appsearch/EnterpriseGlobalSearchSession;Landroid/app/appsearch/AppSearchResult;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
