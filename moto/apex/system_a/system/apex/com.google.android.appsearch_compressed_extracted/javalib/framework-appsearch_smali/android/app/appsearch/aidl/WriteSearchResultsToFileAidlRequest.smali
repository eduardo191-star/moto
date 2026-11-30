.class public Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;
.super Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mBinderCallStartTimeMillis:J

.field private final blacklist mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

.field private final blacklist mDatabaseName:Ljava/lang/String;

.field private final blacklist mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

.field private final blacklist mSearchExpression:Ljava/lang/String;

.field private final blacklist mSearchSpec:Landroid/app/appsearch/SearchSpec;

.field private final blacklist mUserHandle:Landroid/os/UserHandle;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequestCreator;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequestCreator;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method public constructor blacklist <init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Landroid/os/UserHandle;J)V
    .registers 10

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-object v0, p1

    .line 8
    check-cast v0, Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 9
    .line 10
    iput-object p1, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 11
    .line 12
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    iput-object p2, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mDatabaseName:Ljava/lang/String;

    .line 16
    .line 17
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-object p1, p3

    .line 21
    check-cast p1, Landroid/os/ParcelFileDescriptor;

    .line 22
    .line 23
    iput-object p3, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 24
    .line 25
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    iput-object p4, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mSearchExpression:Ljava/lang/String;

    .line 29
    .line 30
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-object p1, p5

    .line 34
    check-cast p1, Landroid/app/appsearch/SearchSpec;

    .line 35
    .line 36
    iput-object p5, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 37
    .line 38
    invoke-static {p6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-object p1, p6

    .line 42
    check-cast p1, Landroid/os/UserHandle;

    .line 43
    .line 44
    iput-object p6, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mUserHandle:Landroid/os/UserHandle;

    .line 45
    .line 46
    iput-wide p7, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mBinderCallStartTimeMillis:J

    .line 47
    .line 48
    return-void
.end method


# virtual methods
.method public blacklist getBinderCallStartTimeMillis()J
    .registers 3

    .line 1
    iget-wide v0, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mBinderCallStartTimeMillis:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public blacklist getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getDatabaseName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mDatabaseName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getParcelFileDescriptor()Landroid/os/ParcelFileDescriptor;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getSearchExpression()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mSearchExpression:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getSearchSpec()Landroid/app/appsearch/SearchSpec;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getUserHandle()Landroid/os/UserHandle;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->mUserHandle:Landroid/os/UserHandle;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequestCreator;->writeToParcel(Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;Landroid/os/Parcel;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
