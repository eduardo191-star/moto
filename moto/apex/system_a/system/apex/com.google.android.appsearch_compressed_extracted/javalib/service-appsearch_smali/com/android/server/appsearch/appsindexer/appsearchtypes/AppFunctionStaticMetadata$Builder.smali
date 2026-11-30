.class public final Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata$Builder;
.super Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1
    const-string v0, "AppFunctionStaticMetadata"

    .line 2
    .line 3
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string p1, "functionId"

    .line 7
    .line 8
    filled-new-array {p2}, [Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p2

    .line 12
    invoke-virtual {p0, p1, p2}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 13
    .line 14
    .line 15
    const/4 p1, 0x1

    .line 16
    new-array p2, p1, [Z

    .line 17
    .line 18
    const/4 p3, 0x0

    .line 19
    aput-boolean p1, p2, p3

    .line 20
    .line 21
    const-string p1, "enabledByDefault"

    .line 22
    .line 23
    invoke-virtual {p0, p1, p2}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;

    .line 24
    .line 25
    .line 26
    return-void
.end method


# virtual methods
.method public final bridge synthetic build()Landroid/app/appsearch/GenericDocument;
    .registers 1

    .line 12
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata$Builder;->build()Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;

    move-result-object p0

    return-object p0
.end method

.method public final bridge synthetic build()Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;
    .registers 1

    .line 11
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata$Builder;->build()Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;

    move-result-object p0

    return-object p0
.end method

.method public final build()Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;

    .line 2
    .line 3
    invoke-super {p0}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument$Builder;->build()Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;-><init>(Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;)V

    .line 8
    .line 9
    .line 10
    return-object v0
.end method
