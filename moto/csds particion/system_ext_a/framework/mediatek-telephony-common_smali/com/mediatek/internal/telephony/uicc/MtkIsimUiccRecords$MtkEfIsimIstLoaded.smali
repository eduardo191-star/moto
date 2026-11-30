.class Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;
.super Ljava/lang/Object;
.source "MtkIsimUiccRecords.java"

# interfaces
.implements Lcom/android/internal/telephony/uicc/IccRecords$IccRecordLoaded;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MtkEfIsimIstLoaded"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;)V

    return-void
.end method


# virtual methods
.method public blacklist getEfName()Ljava/lang/String;
    .registers 2

    .line 93
    const-string v0, "EF_ISIM_IST"

    return-object v0
.end method

.method public blacklist onRecordLoaded(Landroid/os/AsyncResult;)V
    .registers 7
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 96
    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, [B

    .line 97
    .local v0, "data":[B
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    invoke-static {v0}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v2

    # setter for: Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mIsimIst:Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->access$002(Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;Ljava/lang/String;)Ljava/lang/String;

    .line 100
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    new-instance v2, Lcom/mediatek/internal/telephony/uicc/IsimServiceTable;

    invoke-direct {v2, v0}, Lcom/mediatek/internal/telephony/uicc/IsimServiceTable;-><init>([B)V

    iput-object v2, v1, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mIsimServiceTable:Lcom/mediatek/internal/telephony/uicc/IsimServiceTable;

    .line 101
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IST: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    iget-object v3, v3, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mIsimServiceTable:Lcom/mediatek/internal/telephony/uicc/IsimServiceTable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->log(Ljava/lang/String;)V

    .line 103
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mIsimServiceTable:Lcom/mediatek/internal/telephony/uicc/IsimServiceTable;

    sget-object v2, Lcom/mediatek/internal/telephony/uicc/IsimServiceTable$IsimService;->PCSCF_ADDRESS:Lcom/mediatek/internal/telephony/uicc/IsimServiceTable$IsimService;

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/IsimServiceTable;->isAvailable(Lcom/mediatek/internal/telephony/uicc/IsimServiceTable$IsimService;)Z

    move-result v1

    if-nez v1, :cond_4a

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mIsimServiceTable:Lcom/mediatek/internal/telephony/uicc/IsimServiceTable;

    sget-object v2, Lcom/mediatek/internal/telephony/uicc/IsimServiceTable$IsimService;->PCSCF_DISCOVERY:Lcom/mediatek/internal/telephony/uicc/IsimServiceTable$IsimService;

    .line 104
    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/IsimServiceTable;->isAvailable(Lcom/mediatek/internal/telephony/uicc/IsimServiceTable$IsimService;)Z

    move-result v1

    if-eqz v1, :cond_69

    .line 106
    :cond_4a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;
    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->access$100(Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;)Lcom/android/internal/telephony/uicc/IccFileHandler;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    new-instance v3, Lcom/android/internal/telephony/uicc/IsimUiccRecords$EfIsimPcscfLoaded;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    invoke-direct {v3, v4}, Lcom/android/internal/telephony/uicc/IsimUiccRecords$EfIsimPcscfLoaded;-><init>(Lcom/android/internal/telephony/uicc/IsimUiccRecords;)V

    const/16 v4, 0x64

    invoke-virtual {v2, v4, v3}, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    const/16 v3, 0x6f09

    invoke-virtual {v1, v3, v2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFLinearFixedAll(ILandroid/os/Message;)V

    .line 108
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords$MtkEfIsimIstLoaded;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;

    # operator++ for: Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->mRecordsToLoad:I
    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;->access$208(Lcom/mediatek/internal/telephony/uicc/MtkIsimUiccRecords;)I

    .line 110
    :cond_69
    return-void
.end method
