.class public Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;
.super Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mBinderCallStartTimeMillis:J

.field private final blacklist mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

.field private final blacklist mDatabaseName:Ljava/lang/String;

.field private final blacklist mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

.field private final blacklist mSuggestionQueryExpression:Ljava/lang/String;

.field private final blacklist mUserHandle:Landroid/os/UserHandle;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequestCreator;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequestCreator;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method public constructor blacklist <init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSuggestionSpec;Landroid/os/UserHandle;J)V
    .registers 9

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
    iput-object p1, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 11
    .line 12
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    iput-object p2, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mDatabaseName:Ljava/lang/String;

    .line 16
    .line 17
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    iput-object p3, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mSuggestionQueryExpression:Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-object p1, p4

    .line 26
    check-cast p1, Landroid/app/appsearch/SearchSuggestionSpec;

    .line 27
    .line 28
    iput-object p4, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

    .line 29
    .line 30
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-object p1, p5

    .line 34
    check-cast p1, Landroid/os/UserHandle;

    .line 35
    .line 36
    iput-object p5, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mUserHandle:Landroid/os/UserHandle;

    .line 37
    .line 38
    iput-wide p6, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mBinderCallStartTimeMillis:J

    .line 39
    .line 40
    return-void
.end method


# virtual methods
.method public blacklist getBinderCallStartTimeMillis()J
    .registers 3

    .line 1
    iget-wide v0, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mBinderCallStartTimeMillis:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public blacklist getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getDatabaseName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mDatabaseName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getSearchSuggestionSpec()Landroid/app/appsearch/SearchSuggestionSpec;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getSuggestionQueryExpression()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mSuggestionQueryExpression:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getUserHandle()Landroid/os/UserHandle;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->mUserHandle:Landroid/os/UserHandle;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequestCreator;->writeToParcel(Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;Landroid/os/Parcel;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
