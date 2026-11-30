.class public abstract Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStoreMigrationHelperFromV0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field static final DEPRECATED_ACCESSIBLE_SCHEMA_PROPERTY:Ljava/lang/String; = "accessibleSchema"

.field static final DEPRECATED_NOT_DISPLAYED_BY_SYSTEM_PROPERTY:Ljava/lang/String; = "notPlatformSurfaceable"

.field static final DEPRECATED_PACKAGE_NAME_PROPERTY:Ljava/lang/String; = "packageName"

.field static final DEPRECATED_PACKAGE_SCHEMA_TYPE:Ljava/lang/String; = "PackageAccessibleType"

.field static final DEPRECATED_SHA_256_CERT_PROPERTY:Ljava/lang/String; = "sha256Cert"

.field static final DEPRECATED_VISIBILITY_SCHEMA_TYPE:Ljava/lang/String; = "VisibilityType"

.field static final DEPRECATED_VISIBLE_TO_PACKAGES_PROPERTY:Ljava/lang/String; = "packageAccessible"


# direct methods
.method public static getOrCreateBuilder(Ljava/util/Map;Ljava/lang/String;)Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;
    .registers 5

    .line 1
    check-cast p0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;

    .line 8
    .line 9
    if-nez v0, :cond_20

    .line 10
    .line 11
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;

    .line 12
    .line 13
    const-string v1, ""

    .line 14
    .line 15
    const-string v2, "VisibilityType"

    .line 16
    .line 17
    invoke-direct {v0, v1, p1, v2}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    new-instance v1, Landroid/util/ArraySet;

    .line 21
    .line 22
    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object v1, v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;->mPackageIdentifiers:Ljava/util/Set;

    .line 26
    .line 27
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    :cond_20
    return-object v0
.end method
