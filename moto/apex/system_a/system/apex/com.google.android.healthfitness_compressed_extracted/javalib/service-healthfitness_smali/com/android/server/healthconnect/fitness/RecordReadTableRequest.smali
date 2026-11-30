.class public final Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final mReadTableRequest:Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

.field public final mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;->mReadTableRequest:Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 7
    .line 8
    return-void
.end method
