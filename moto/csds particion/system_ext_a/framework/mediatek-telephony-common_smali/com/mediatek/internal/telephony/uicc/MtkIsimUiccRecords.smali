.class public Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;
.super Lcom/android/internal/telephony/uicc/IsimUiccRecords;
.source "MtkIsimUiccRecords.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;
    }
.end annotation


# static fields
.field protected static final blacklist LOG_TAG:Ljava/lang/String; = "MtkIsimUiccRecords"


# instance fields
.field blacklist mEfGbanlList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation
.end field

.field private blacklist mIsimGbabp:Ljava/lang/String;

.field blacklist mIsimServiceTable:Lcom/mediatek/internal/telephony/uicc/IsimServiceTable;

.field private blacklist mSlotId:I


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 6
    .param p1, "app"    # Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .param p2, "c"    # Landroid/content/Context;
    .param p3, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 73
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/uicc/IsimUiccRecords;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MtkIsimUiccRecords X ctor this="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->log(Ljava/lang/String;)V

    .line 77
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->getPhoneId()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mSlotId:I

    .line 79
    return-void
.end method

.method static synthetic blacklist access$002(Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;
    .param p1, "x1"    # Ljava/lang/String;

    .line 61
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mIsimIst:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;)Lcom/android/internal/telephony/uicc/IccFileHandler;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    .line 61
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    return-object v0
.end method

.method static synthetic blacklist access$208(Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;)I
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    .line 61
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mRecordsToLoad:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mRecordsToLoad:I

    return v0
.end method


# virtual methods
.method protected blacklist createEfIsimIstLoaded()Lcom/android/internal/telephony/uicc/IccRecords$IccRecordLoaded;
    .registers 3

    .line 88
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded-IA;)V

    return-object v0
.end method

.method protected blacklist fetchPcscfRecord()V
    .registers 1

    .line 84
    return-void
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ISIM] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkIsimUiccRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ISIM] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkIsimUiccRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    return-void
.end method
