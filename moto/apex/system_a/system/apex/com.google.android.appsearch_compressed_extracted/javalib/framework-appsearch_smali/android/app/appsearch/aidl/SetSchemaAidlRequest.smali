.class public final Landroid/app/appsearch/aidl/SetSchemaAidlRequest;
.super Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/app/appsearch/aidl/SetSchemaAidlRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mBinderCallStartTimeMillis:J

.field private final blacklist mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

.field private final blacklist mDatabaseName:Ljava/lang/String;

.field private final blacklist mForceOverride:Z

.field private final blacklist mSchemaMigrationCallType:I

.field private final blacklist mSchemaVersion:I

.field private final blacklist mSchemas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/app/appsearch/AppSearchSchema;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSchemasWipeoutAccountPropertyPaths:Landroid/os/Bundle;

.field private final blacklist mUserHandle:Landroid/os/UserHandle;

.field private final blacklist mVisibilityConfigs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/app/appsearch/InternalVisibilityConfig;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/app/appsearch/aidl/SetSchemaAidlRequestCreator;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/aidl/SetSchemaAidlRequestCreator;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method public constructor blacklist <init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZILandroid/os/UserHandle;JILandroid/os/Bundle;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/appsearch/aidl/AppSearchAttributionSource;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/app/appsearch/AppSearchSchema;",
            ">;",
            "Ljava/util/List<",
            "Landroid/app/appsearch/InternalVisibilityConfig;",
            ">;ZI",
            "Landroid/os/UserHandle;",
            "JI",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;-><init>()V

    .line 2
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    iput-object p1, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 3
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mDatabaseName:Ljava/lang/String;

    .line 4
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p3, Ljava/util/List;

    iput-object p3, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mSchemas:Ljava/util/List;

    .line 5
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p4, Ljava/util/List;

    iput-object p4, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mVisibilityConfigs:Ljava/util/List;

    .line 6
    iput-boolean p5, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mForceOverride:Z

    .line 7
    iput p6, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mSchemaVersion:I

    .line 8
    invoke-static {p7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p7

    check-cast p1, Landroid/os/UserHandle;

    iput-object p7, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mUserHandle:Landroid/os/UserHandle;

    .line 9
    iput-wide p8, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mBinderCallStartTimeMillis:J

    .line 10
    iput p10, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mSchemaMigrationCallType:I

    .line 11
    iput-object p11, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mSchemasWipeoutAccountPropertyPaths:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public blacklist getBinderCallStartTimeMillis()J
    .registers 3

    .line 1
    iget-wide v0, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mBinderCallStartTimeMillis:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public blacklist getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getDatabaseName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mDatabaseName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getSchemaMigrationCallType()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mSchemaMigrationCallType:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getSchemaVersion()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mSchemaVersion:I

    .line 2
    .line 3
    return p0
.end method

.method public blacklist getSchemas()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/appsearch/AppSearchSchema;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mSchemas:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getSchemasWipeoutAccountPropertyPaths()Landroid/os/Bundle;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mSchemasWipeoutAccountPropertyPaths:Landroid/os/Bundle;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getUserHandle()Landroid/os/UserHandle;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mUserHandle:Landroid/os/UserHandle;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getVisibilityConfigs()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/appsearch/InternalVisibilityConfig;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mVisibilityConfigs:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist isForceOverride()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->mForceOverride:Z

    .line 2
    .line 3
    return p0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequestCreator;->writeToParcel(Landroid/app/appsearch/aidl/SetSchemaAidlRequest;Landroid/os/Parcel;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
