.class Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PrimaryDexUseRecord"
.end annotation


# instance fields
.field mLastUsedAtMs:J


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 1288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 1289
    iput-wide v0, p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;->mLastUsedAtMs:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;-><init>()V

    return-void
.end method


# virtual methods
.method fromProto(Lcom/android/server/art/proto/PrimaryDexUseRecordProto;)V
    .registers 4

    .line 1296
    invoke-virtual {p1}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto;->getLastUsedAtMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;->mLastUsedAtMs:J

    const-wide/16 p0, 0x0

    cmp-long p0, v0, p0

    if-lez p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    .line 1297
    :goto_f
    invoke-static {p0}, Lcom/android/server/art/Utils;->check(Z)V

    return-void
.end method

.method toProto(Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;)V
    .registers 4

    .line 1292
    iget-wide v0, p0, Lcom/android/server/art/DexUseManagerLocal$PrimaryDexUseRecord;->mLastUsedAtMs:J

    invoke-virtual {p1, v0, v1}, Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;->setLastUsedAtMs(J)Lcom/android/server/art/proto/PrimaryDexUseRecordProto$Builder;

    return-void
.end method
