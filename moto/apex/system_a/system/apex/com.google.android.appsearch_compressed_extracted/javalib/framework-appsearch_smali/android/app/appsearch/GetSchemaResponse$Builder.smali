.class public final Landroid/app/appsearch/GetSchemaResponse$Builder;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/GetSchemaResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mBuilt:Z

.field private blacklist mSchemas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/app/appsearch/AppSearchSchema;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mVersion:I

.field private blacklist mVisibilityConfigBuilders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/app/appsearch/InternalVisibilityConfig$Builder;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor whitelist <init>()V
    .registers 3

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 120
    iput v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVersion:I

    .line 121
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemas:Ljava/util/ArrayList;

    .line 122
    iput-boolean v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mBuilt:Z

    const/4 v0, 0x1

    .line 123
    invoke-virtual {p0, v0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->setVisibilitySettingSupported(Z)Landroid/app/appsearch/GetSchemaResponse$Builder;

    return-void
.end method

.method public constructor whitelist <init>(Landroid/app/appsearch/GetSchemaResponse;)V
    .registers 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVersion:I

    .line 6
    .line 7
    new-instance v1, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v1, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemas:Ljava/util/ArrayList;

    .line 13
    .line 14
    iput-boolean v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mBuilt:Z

    .line 15
    .line 16
    const/4 v1, 0x1

    .line 17
    invoke-virtual {p0, v1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->setVisibilitySettingSupported(Z)Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 18
    .line 19
    .line 20
    invoke-static {p1}, Landroid/app/appsearch/GetSchemaResponse;->-$$Nest$fgetmVersion(Landroid/app/appsearch/GetSchemaResponse;)I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    iput v1, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVersion:I

    .line 25
    .line 26
    iget-object v1, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemas:Ljava/util/ArrayList;

    .line 27
    .line 28
    iget-object v2, p1, Landroid/app/appsearch/GetSchemaResponse;->mSchemas:Ljava/util/List;

    .line 29
    .line 30
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 31
    .line 32
    .line 33
    iget-object v1, p1, Landroid/app/appsearch/GetSchemaResponse;->mVisibilityConfigs:Ljava/util/List;

    .line 34
    .line 35
    if-eqz v1, :cond_43

    .line 36
    .line 37
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    :goto_28
    if-ge v0, v1, :cond_43

    .line 42
    .line 43
    iget-object v2, p1, Landroid/app/appsearch/GetSchemaResponse;->mVisibilityConfigs:Ljava/util/List;

    .line 44
    .line 45
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    check-cast v2, Landroid/app/appsearch/InternalVisibilityConfig;

    .line 50
    .line 51
    iget-object v3, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVisibilityConfigBuilders:Ljava/util/Map;

    .line 52
    .line 53
    invoke-virtual {v2}, Landroid/app/appsearch/InternalVisibilityConfig;->getSchemaType()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    new-instance v5, Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 58
    .line 59
    invoke-direct {v5, v2}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;-><init>(Landroid/app/appsearch/InternalVisibilityConfig;)V

    .line 60
    .line 61
    .line 62
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    add-int/lit8 v0, v0, 0x1

    .line 66
    .line 67
    goto :goto_28

    .line 68
    :cond_43
    iget-object p1, p1, Landroid/app/appsearch/GetSchemaResponse;->mSchemasWipeoutAccountPropertyPathsBundle:Landroid/os/Bundle;

    .line 69
    .line 70
    if-eqz p1, :cond_75

    .line 71
    .line 72
    new-instance v0, Landroid/util/ArrayMap;

    .line 73
    .line 74
    invoke-virtual {p1}, Landroid/os/Bundle;->size()I

    .line 75
    .line 76
    .line 77
    move-result v1

    .line 78
    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 79
    .line 80
    .line 81
    iput-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 82
    .line 83
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    :goto_5a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 92
    .line 93
    .line 94
    move-result v1

    .line 95
    if-eqz v1, :cond_75

    .line 96
    .line 97
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    check-cast v1, Ljava/lang/String;

    .line 102
    .line 103
    iget-object v2, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 104
    .line 105
    new-instance v3, Landroid/util/ArraySet;

    .line 106
    .line 107
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 108
    .line 109
    .line 110
    move-result-object v4

    .line 111
    invoke-direct {v3, v4}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 112
    .line 113
    .line 114
    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    goto :goto_5a

    .line 118
    :cond_75
    return-void
.end method

.method private blacklist getOrCreateVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;
    .registers 3

    .line 1
    iget-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVisibilityConfigBuilders:Ljava/util/Map;

    .line 2
    .line 3
    if-eqz v0, :cond_17

    .line 4
    .line 5
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 10
    .line 11
    if-nez v0, :cond_16

    .line 12
    .line 13
    new-instance v0, Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 14
    .line 15
    invoke-direct {v0, p1}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVisibilityConfigBuilders:Ljava/util/Map;

    .line 19
    .line 20
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    :cond_16
    return-object v0

    .line 24
    :cond_17
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 25
    .line 26
    const-string p1, "GetSchemaResponse is not configured withvisibility setting support"

    .line 27
    .line 28
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    throw p0
.end method

.method private blacklist getVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;
    .registers 2

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVisibilityConfigBuilders:Ljava/util/Map;

    .line 2
    .line 3
    if-eqz p0, :cond_b

    .line 4
    .line 5
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 13
    .line 14
    const-string p1, "GetSchemaResponse is not configured withvisibility setting support"

    .line 15
    .line 16
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    throw p0
.end method

.method private blacklist resetIfBuilt()V
    .registers 3

    .line 1
    iget-boolean v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mBuilt:Z

    .line 2
    .line 3
    if-eqz v0, :cond_20

    .line 4
    .line 5
    new-instance v0, Ljava/util/ArrayList;

    .line 6
    .line 7
    iget-object v1, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemas:Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemas:Ljava/util/ArrayList;

    .line 13
    .line 14
    iget-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 15
    .line 16
    if-eqz v0, :cond_1d

    .line 17
    .line 18
    new-instance v0, Landroid/util/ArrayMap;

    .line 19
    .line 20
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 29
    .line 30
    :cond_1d
    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mBuilt:Z

    .line 32
    .line 33
    :cond_20
    return-void
.end method


# virtual methods
.method public whitelist addSchema(Landroid/app/appsearch/AppSearchSchema;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemas:Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method public whitelist addSchemaTypeNotDisplayedBySystem(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->getOrCreateVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    const/4 v0, 0x1

    .line 12
    invoke-virtual {p1, v0}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->setNotDisplayedBySystem(Z)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 13
    .line 14
    .line 15
    return-object p0
.end method

.method public whitelist build()Landroid/app/appsearch/GetSchemaResponse;
    .registers 7

    .line 1
    iget-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVisibilityConfigBuilders:Ljava/util/Map;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_28

    .line 5
    .line 6
    new-instance v0, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    iget-object v2, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVisibilityConfigBuilders:Ljava/util/Map;

    .line 12
    .line 13
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    if-eqz v3, :cond_29

    .line 26
    .line 27
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    check-cast v3, Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 32
    .line 33
    invoke-virtual {v3}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->build()Landroid/app/appsearch/InternalVisibilityConfig;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    goto :goto_14

    .line 41
    :cond_28
    move-object v0, v1

    .line 42
    :cond_29
    iget-object v2, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 43
    .line 44
    if-eqz v2, :cond_5d

    .line 45
    .line 46
    new-instance v1, Landroid/os/Bundle;

    .line 47
    .line 48
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 49
    .line 50
    .line 51
    iget-object v2, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 52
    .line 53
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    :goto_3c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    if-eqz v3, :cond_5d

    .line 66
    .line 67
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v3

    .line 71
    check-cast v3, Ljava/util/Map$Entry;

    .line 72
    .line 73
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v4

    .line 77
    check-cast v4, Ljava/lang/String;

    .line 78
    .line 79
    new-instance v5, Ljava/util/ArrayList;

    .line 80
    .line 81
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v3

    .line 85
    check-cast v3, Ljava/util/Collection;

    .line 86
    .line 87
    invoke-direct {v5, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 91
    .line 92
    .line 93
    goto :goto_3c

    .line 94
    :cond_5d
    const/4 v2, 0x1

    .line 95
    iput-boolean v2, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mBuilt:Z

    .line 96
    .line 97
    new-instance v2, Landroid/app/appsearch/GetSchemaResponse;

    .line 98
    .line 99
    iget v3, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVersion:I

    .line 100
    .line 101
    iget-object p0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemas:Ljava/util/ArrayList;

    .line 102
    .line 103
    invoke-direct {v2, v3, p0, v0, v1}, Landroid/app/appsearch/GetSchemaResponse;-><init>(ILjava/util/List;Ljava/util/List;Landroid/os/Bundle;)V

    .line 104
    .line 105
    .line 106
    return-object v2
.end method

.method public whitelist clearPubliclyVisibleSchema(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->getVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    if-eqz p1, :cond_10

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-virtual {p1, v0}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->setPubliclyVisibleTargetPackage(Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 15
    .line 16
    .line 17
    :cond_10
    return-object p0
.end method

.method public whitelist clearRequiredPermissionsForSchemaTypeVisibility(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->getVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    if-eqz p1, :cond_f

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->clearVisibleToPermissions()Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 14
    .line 15
    .line 16
    :cond_f
    return-object p0
.end method

.method public whitelist clearSchemaTypeNotDisplayedBySystem(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->getVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    if-eqz p1, :cond_10

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-virtual {p1, v0}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->setNotDisplayedBySystem(Z)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 15
    .line 16
    .line 17
    :cond_10
    return-object p0
.end method

.method public whitelist clearSchemaTypeVisibleToConfigs(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->getVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    if-eqz p1, :cond_f

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->clearVisibleToConfig()Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 14
    .line 15
    .line 16
    :cond_f
    return-object p0
.end method

.method public whitelist clearSchemaTypeVisibleToPackages(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->getVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    if-eqz p1, :cond_f

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->clearVisibleToPackages()Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 14
    .line 15
    .line 16
    :cond_f
    return-object p0
.end method

.method public blacklist clearSchemaTypeWipeoutAccountPropertyPaths(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 8
    .line 9
    if-nez v0, :cond_11

    .line 10
    .line 11
    new-instance v0, Landroid/util/ArrayMap;

    .line 12
    .line 13
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 17
    .line 18
    :cond_11
    iget-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 19
    .line 20
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    return-object p0
.end method

.method public whitelist clearSchemas()Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemas:Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 7
    .line 8
    .line 9
    return-object p0
.end method

.method public whitelist setPubliclyVisibleSchema(Ljava/lang/String;Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 8
    .line 9
    .line 10
    invoke-direct {p0, p1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->getOrCreateVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {p1, p2}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->setPubliclyVisibleTargetPackage(Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 15
    .line 16
    .line 17
    return-object p0
.end method

.method public whitelist setRequiredPermissionsForSchemaTypeVisibility(Ljava/lang/String;Ljava/util/Set;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;)",
            "Landroid/app/appsearch/GetSchemaResponse$Builder;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 8
    .line 9
    .line 10
    invoke-direct {p0, p1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->getOrCreateVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    :goto_11
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_21

    .line 23
    .line 24
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    check-cast v0, Ljava/util/Set;

    .line 29
    .line 30
    invoke-virtual {p1, v0}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->addVisibleToPermissions(Ljava/util/Set;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 31
    .line 32
    .line 33
    goto :goto_11

    .line 34
    :cond_21
    return-object p0
.end method

.method public whitelist setSchemaTypeVisibleToConfigs(Ljava/lang/String;Ljava/util/Set;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Landroid/app/appsearch/SchemaVisibilityConfig;",
            ">;)",
            "Landroid/app/appsearch/GetSchemaResponse$Builder;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 8
    .line 9
    .line 10
    invoke-direct {p0, p1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->getOrCreateVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    :goto_11
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_21

    .line 23
    .line 24
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    check-cast v0, Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 29
    .line 30
    invoke-virtual {p1, v0}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->addVisibleToConfig(Landroid/app/appsearch/SchemaVisibilityConfig;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 31
    .line 32
    .line 33
    goto :goto_11

    .line 34
    :cond_21
    return-object p0
.end method

.method public whitelist setSchemaTypeVisibleToPackages(Ljava/lang/String;Ljava/util/Set;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Landroid/app/appsearch/PackageIdentifier;",
            ">;)",
            "Landroid/app/appsearch/GetSchemaResponse$Builder;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 8
    .line 9
    .line 10
    invoke-direct {p0, p1}, Landroid/app/appsearch/GetSchemaResponse$Builder;->getOrCreateVisibilityConfigBuilder(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    :goto_11
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_21

    .line 23
    .line 24
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    check-cast v0, Landroid/app/appsearch/PackageIdentifier;

    .line 29
    .line 30
    invoke-virtual {p1, v0}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->addVisibleToPackage(Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 31
    .line 32
    .line 33
    goto :goto_11

    .line 34
    :cond_21
    return-object p0
.end method

.method public blacklist setSchemaTypeWipeoutAccountPropertyPaths(Ljava/lang/String;Ljava/util/Collection;)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Landroid/app/appsearch/PropertyPath;",
            ">;)",
            "Landroid/app/appsearch/GetSchemaResponse$Builder;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 11
    .line 12
    if-nez v0, :cond_14

    .line 13
    .line 14
    new-instance v0, Landroid/util/ArrayMap;

    .line 15
    .line 16
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 20
    .line 21
    :cond_14
    new-instance v0, Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 28
    .line 29
    .line 30
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object p2

    .line 34
    :goto_21
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-eqz v1, :cond_35

    .line 39
    .line 40
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    check-cast v1, Landroid/app/appsearch/PropertyPath;

    .line 45
    .line 46
    invoke-virtual {v1}, Landroid/app/appsearch/PropertyPath;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    goto :goto_21

    .line 54
    :cond_35
    iget-object p2, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 55
    .line 56
    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object p2

    .line 60
    check-cast p2, Ljava/util/Set;

    .line 61
    .line 62
    if-nez p2, :cond_49

    .line 63
    .line 64
    new-instance p2, Landroid/util/ArraySet;

    .line 65
    .line 66
    invoke-direct {p2}, Landroid/util/ArraySet;-><init>()V

    .line 67
    .line 68
    .line 69
    iget-object v1, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mSchemasWipeoutAccountPropertyPaths:Ljava/util/Map;

    .line 70
    .line 71
    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    :cond_49
    invoke-interface {p2, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 75
    .line 76
    .line 77
    return-object p0
.end method

.method public whitelist setVersion(I)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 4

    .line 1
    if-ltz p1, :cond_4

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    goto :goto_5

    .line 5
    :cond_4
    const/4 v0, 0x0

    .line 6
    :goto_5
    const-string v1, "Version must be a non-negative number."

    .line 7
    .line 8
    invoke-static {v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->resetIfBuilt()V

    .line 12
    .line 13
    .line 14
    iput p1, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVersion:I

    .line 15
    .line 16
    return-object p0
.end method

.method public blacklist setVisibilitySettingSupported(Z)Landroid/app/appsearch/GetSchemaResponse$Builder;
    .registers 2

    .line 1
    if-eqz p1, :cond_a

    .line 2
    .line 3
    new-instance p1, Landroid/util/ArrayMap;

    .line 4
    .line 5
    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p1, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVisibilityConfigBuilders:Ljava/util/Map;

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_a
    const/4 p1, 0x0

    .line 12
    iput-object p1, p0, Landroid/app/appsearch/GetSchemaResponse$Builder;->mVisibilityConfigBuilders:Ljava/util/Map;

    .line 13
    .line 14
    return-object p0
.end method
