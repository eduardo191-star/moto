.class public final Landroid/app/appsearch/AppSearchAccount$Builder;
.super Landroid/app/appsearch/GenericDocument$Builder;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/AppSearchAccount;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/app/appsearch/GenericDocument$Builder<",
        "Landroid/app/appsearch/AppSearchAccount$Builder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1
    const-string v0, "builtin:Account"

    .line 2
    .line 3
    invoke-direct {p0, p1, p2, v0}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/app/appsearch/AppSearchAccount;
    .registers 2

    .line 1
    new-instance v0, Landroid/app/appsearch/AppSearchAccount;

    .line 2
    .line 3
    invoke-super {p0}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Landroid/app/appsearch/AppSearchAccount;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 8
    .line 9
    .line 10
    return-object v0
.end method

.method public bridge synthetic whitelist build()Landroid/app/appsearch/GenericDocument;
    .registers 1

    .line 11
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchAccount$Builder;->build()Landroid/app/appsearch/AppSearchAccount;

    move-result-object p0

    return-object p0
.end method

.method public blacklist setAccountId(Ljava/lang/String;)Landroid/app/appsearch/AppSearchAccount$Builder;
    .registers 3

    .line 1
    const-string v0, "accountId"

    .line 2
    .line 3
    filled-new-array {p1}, [Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, v0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Landroid/app/appsearch/AppSearchAccount$Builder;

    .line 12
    .line 13
    return-object p0
.end method

.method public blacklist setAccountName(Ljava/lang/String;)Landroid/app/appsearch/AppSearchAccount$Builder;
    .registers 3

    .line 1
    const-string v0, "accountName"

    .line 2
    .line 3
    filled-new-array {p1}, [Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, v0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Landroid/app/appsearch/AppSearchAccount$Builder;

    .line 12
    .line 13
    return-object p0
.end method

.method public blacklist setAccountType(Ljava/lang/String;)Landroid/app/appsearch/AppSearchAccount$Builder;
    .registers 3

    .line 1
    const-string v0, "accountType"

    .line 2
    .line 3
    filled-new-array {p1}, [Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, v0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Landroid/app/appsearch/AppSearchAccount$Builder;

    .line 12
    .line 13
    return-object p0
.end method
