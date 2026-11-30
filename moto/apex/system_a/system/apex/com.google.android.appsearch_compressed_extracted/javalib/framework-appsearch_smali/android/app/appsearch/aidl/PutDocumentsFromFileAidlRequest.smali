.class public Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;
.super Landroid/app/appsearch/safeparcel/AbstractSafeParcelable;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mBinderCallStartTimeMillis:J

.field private final blacklist mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

.field private final blacklist mDatabaseName:Ljava/lang/String;

.field private final blacklist mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

.field private final blacklist mSchemaMigrationStats:Landroid/app/appsearch/stats/SchemaMigrationStats;

.field private final blacklist mTotalLatencyStartTimeMillis:J

.field private final blacklist mUserHandle:Landroid/os/UserHandle;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequestCreator;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequestCreator;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method public constructor blacklist <init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;Landroid/os/UserHandle;Landroid/app/appsearch/stats/SchemaMigrationStats;JJ)V
    .registers 11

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
    iput-object p1, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 11
    .line 12
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    iput-object p2, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mDatabaseName:Ljava/lang/String;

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
    iput-object p3, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 24
    .line 25
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-object p1, p4

    .line 29
    check-cast p1, Landroid/os/UserHandle;

    .line 30
    .line 31
    iput-object p4, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mUserHandle:Landroid/os/UserHandle;

    .line 32
    .line 33
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-object p1, p5

    .line 37
    check-cast p1, Landroid/app/appsearch/stats/SchemaMigrationStats;

    .line 38
    .line 39
    iput-object p5, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mSchemaMigrationStats:Landroid/app/appsearch/stats/SchemaMigrationStats;

    .line 40
    .line 41
    iput-wide p6, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mTotalLatencyStartTimeMillis:J

    .line 42
    .line 43
    iput-wide p8, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mBinderCallStartTimeMillis:J

    .line 44
    .line 45
    return-void
.end method


# virtual methods
.method public blacklist getBinderCallStartTimeMillis()J
    .registers 3

    .line 1
    iget-wide v0, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mBinderCallStartTimeMillis:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public blacklist getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mCallerAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getDatabaseName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mDatabaseName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getParcelFileDescriptor()Landroid/os/ParcelFileDescriptor;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getSchemaMigrationStats()Landroid/app/appsearch/stats/SchemaMigrationStats;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mSchemaMigrationStats:Landroid/app/appsearch/stats/SchemaMigrationStats;

    .line 2
    .line 3
    return-object p0
.end method

.method public blacklist getTotalLatencyStartTimeMillis()J
    .registers 3

    .line 1
    iget-wide v0, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mTotalLatencyStartTimeMillis:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public blacklist getUserHandle()Landroid/os/UserHandle;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->mUserHandle:Landroid/os/UserHandle;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequestCreator;->writeToParcel(Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;Landroid/os/Parcel;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
