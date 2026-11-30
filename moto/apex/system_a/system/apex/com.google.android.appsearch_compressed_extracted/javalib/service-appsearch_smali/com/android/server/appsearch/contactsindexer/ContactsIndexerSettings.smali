.class public final Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;
.super Lcom/android/server/appsearch/indexer/BaseSettings;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mLastContactDeleteTimestampMillis:J

.field public mLastContactUpdateTimestampMillis:J

.field public mLastDeltaUpdateTimestampMillis:J

.field public mLastFullUpdateTimestampMillis:J


# virtual methods
.method public final reset()V
    .registers 4

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    iput-wide v0, p0, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J

    .line 4
    .line 5
    iput-wide v0, p0, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastAttemptedUpdateTimestampMillis:J

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    iput v2, p0, Lcom/android/server/appsearch/indexer/BaseSettings;->mIndexerForceUpdateEmergencyCounter:I

    .line 9
    .line 10
    iput-wide v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastFullUpdateTimestampMillis:J

    .line 11
    .line 12
    iput-wide v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastDeltaUpdateTimestampMillis:J

    .line 13
    .line 14
    iput-wide v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactUpdateTimestampMillis:J

    .line 15
    .line 16
    iput-wide v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactDeleteTimestampMillis:J

    .line 17
    .line 18
    return-void
.end method
