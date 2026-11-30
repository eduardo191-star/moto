.class public final Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final mDeleteTableRequest:Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

.field public final mRecordType:I


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;->mDeleteTableRequest:Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 5
    .line 6
    iput p2, p0, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;->mRecordType:I

    .line 7
    .line 8
    return-void
.end method
