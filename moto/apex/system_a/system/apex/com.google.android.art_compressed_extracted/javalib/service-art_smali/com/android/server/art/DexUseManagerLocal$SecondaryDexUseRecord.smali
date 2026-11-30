.class Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SecondaryDexUseRecord"
.end annotation


# instance fields
.field mAbiName:Ljava/lang/String;

.field mClassLoaderContext:Ljava/lang/String;

.field mLastUsedAtMs:J


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 1301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1305
    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mClassLoaderContext:Ljava/lang/String;

    .line 1306
    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mAbiName:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 1307
    iput-wide v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mLastUsedAtMs:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;-><init>()V

    return-void
.end method


# virtual methods
.method fromProto(Lcom/android/server/art/proto/SecondaryDexUseRecordProto;)V
    .registers 4

    .line 1316
    invoke-virtual {p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->getClassLoaderContext()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mClassLoaderContext:Ljava/lang/String;

    .line 1317
    invoke-virtual {p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->getAbiName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/Utils;->assertNonEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mAbiName:Ljava/lang/String;

    .line 1318
    invoke-virtual {p1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto;->getLastUsedAtMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mLastUsedAtMs:J

    const-wide/16 p0, 0x0

    cmp-long p0, v0, p0

    if-lez p0, :cond_22

    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    .line 1319
    :goto_23
    invoke-static {p0}, Lcom/android/server/art/Utils;->check(Z)V

    return-void
.end method

.method toProto(Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;)V
    .registers 4

    .line 1310
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mClassLoaderContext:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;->setClassLoaderContext(Ljava/lang/String;)Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mAbiName:Ljava/lang/String;

    .line 1311
    invoke-virtual {p1, v0}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;->setAbiName(Ljava/lang/String;)Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;

    move-result-object p1

    iget-wide v0, p0, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;->mLastUsedAtMs:J

    .line 1312
    invoke-virtual {p1, v0, v1}, Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;->setLastUsedAtMs(J)Lcom/android/server/art/proto/SecondaryDexUseRecordProto$Builder;

    return-void
.end method
