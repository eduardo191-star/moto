.class public Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;
.super Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;
.source "MtkRadioExSimProxy.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioExSimProxy"


# instance fields
.field private volatile blacklist mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;-><init>()V

    .line 45
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    return-void
.end method

.method private static blacklist convertToAidlPhbEntryExt(Lcom/mediatek/internal/telephony/phb/PBEntry;)Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    .registers 3
    .param p0, "pbe"    # Lcom/mediatek/internal/telephony/phb/PBEntry;

    .line 666
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;-><init>()V

    .line 669
    .local v0, "pee":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getIndex1()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->index:I

    .line 670
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getNumber()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->number:Ljava/lang/String;

    .line 671
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getType()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->type:I

    .line 672
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getText()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->text:Ljava/lang/String;

    .line 673
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getHidden()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->hidden:I

    .line 674
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getGroup()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->group:Ljava/lang/String;

    .line 675
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getAdnumber()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->adnumber:Ljava/lang/String;

    .line 676
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getAdtype()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->adtype:I

    .line 677
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getSecondtext()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->secondtext:Ljava/lang/String;

    .line 678
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getEmail()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;->email:Ljava/lang/String;

    .line 680
    return-object v0
.end method

.method private blacklist convertToAidlPhbEntryStructure(Lcom/mediatek/internal/telephony/phb/PhbEntry;)Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    .registers 4
    .param p1, "pe"    # Lcom/mediatek/internal/telephony/phb/PhbEntry;

    .line 602
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;-><init>()V

    .line 605
    .local v0, "pes":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    iget v1, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->type:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->type:I

    .line 606
    iget v1, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->index:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->index:I

    .line 607
    iget-object v1, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->number:Ljava/lang/String;

    .line 608
    iget v1, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->ton:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->ton:I

    .line 609
    iget-object v1, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->alphaId:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;->alphaId:Ljava/lang/String;

    .line 611
    return-object v0
.end method

.method private static blacklist convertToHalPhbEntryExt(Lcom/mediatek/internal/telephony/phb/PBEntry;)Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;
    .registers 3
    .param p0, "pbe"    # Lcom/mediatek/internal/telephony/phb/PBEntry;

    .line 647
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;-><init>()V

    .line 650
    .local v0, "pee":Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getIndex1()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->index:I

    .line 651
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getNumber()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->number:Ljava/lang/String;

    .line 652
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getType()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->type:I

    .line 653
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getText()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->text:Ljava/lang/String;

    .line 654
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getHidden()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->hidden:I

    .line 655
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getGroup()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->group:Ljava/lang/String;

    .line 656
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getAdnumber()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->adnumber:Ljava/lang/String;

    .line 657
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getAdtype()I

    move-result v1

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->adtype:I

    .line 658
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getSecondtext()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->secondtext:Ljava/lang/String;

    .line 659
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/PBEntry;->getEmail()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;->email:Ljava/lang/String;

    .line 661
    return-object v0
.end method

.method private blacklist convertToHalPhbEntryStructure(Lcom/mediatek/internal/telephony/phb/PhbEntry;)Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;
    .registers 4
    .param p1, "pe"    # Lcom/mediatek/internal/telephony/phb/PhbEntry;

    .line 583
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;-><init>()V

    .line 586
    .local v0, "pes":Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;
    iget v1, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->type:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;->type:I

    .line 587
    iget v1, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->index:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;->index:I

    .line 588
    iget-object v1, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;->number:Ljava/lang/String;

    .line 589
    iget v1, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->ton:I

    iput v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;->ton:I

    .line 590
    iget-object v1, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->alphaId:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;->alphaId:Ljava/lang/String;

    .line 592
    return-object v0
.end method


# virtual methods
.method public blacklist clear()V
    .registers 2

    .line 92
    sget-object v0, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 93
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 94
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    .line 95
    return-void
.end method

.method public blacklist deleteUPBEntry(IIII)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "entryType"    # I
    .param p3, "adnIndex"    # I
    .param p4, "entryIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 267
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 268
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 269
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->deleteUPBEntry(IIIII)V

    goto :goto_1d

    .line 272
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3, p4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->deleteUPBEntry(IIII)V

    .line 274
    :goto_1d
    return-void
.end method

.method public blacklist editUPBEntry(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "entryType"    # I
    .param p3, "adnIndex"    # I
    .param p4, "entryIndex"    # I
    .param p5, "strVal"    # Ljava/lang/String;
    .param p6, "tonForNum"    # Ljava/lang/String;
    .param p7, "aasAnrIndex"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 289
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 290
    :cond_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 291
    .local v0, "arrList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 292
    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 293
    invoke-static {p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 294
    invoke-virtual {v0, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 295
    if-nez p2, :cond_2c

    .line 296
    invoke-virtual {v0, p6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 297
    invoke-virtual {v0, p7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 300
    :cond_2c
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_45

    .line 301
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 302
    .local v1, "newArr":[Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v1, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->editUPBEntry(I[Ljava/lang/String;I)V

    .line 303
    .end local v1    # "newArr":[Ljava/lang/String;
    goto :goto_4a

    .line 304
    :cond_45
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v1, p1, v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->editUPBEntry(ILjava/util/ArrayList;)V

    .line 306
    :goto_4a
    return-void
.end method

.method public blacklist getATR(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 189
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 190
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 191
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->getATR(II)V

    goto :goto_19

    .line 193
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getATR(I)V

    .line 195
    :goto_19
    return-void
.end method

.method public blacklist getAidl()Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;
    .registers 2

    .line 84
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    return-object v0
.end method

.method public blacklist getIccid(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 235
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 236
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 237
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->getIccid(II)V

    goto :goto_19

    .line 239
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getIccid(I)V

    .line 241
    :goto_19
    return-void
.end method

.method public blacklist getPhoneBookMemStorage(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 313
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 314
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 315
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->getPhoneBookMemStorage(II)V

    goto :goto_19

    .line 318
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getPhoneBookMemStorage(I)V

    .line 320
    :goto_19
    return-void
.end method

.method public blacklist getPhoneBookStringsLength(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 327
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 328
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 329
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->getPhoneBookStringsLength(II)V

    goto :goto_19

    .line 332
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getPhoneBookStringsLength(I)V

    .line 334
    :goto_19
    return-void
.end method

.method public blacklist getSimTypeInfo(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 204
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 205
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->getInterfaceVersion()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1d

    .line 206
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->getSimTypeInfo(II)V

    .line 210
    return-void

    .line 208
    :cond_1d
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "getSimTypeInfo isn\'t supported before AIDL"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist handleStkCallSetupRequestFromSimWithResCode(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "resultCode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 173
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 174
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 175
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->handleStkCallSetupRequestFromSimWithResCode(III)V

    goto :goto_19

    .line 178
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->handleStkCallSetupRequestFromSimWithResCode(II)V

    .line 180
    :goto_19
    return-void
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 103
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist queryNetworkLock(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "category"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 731
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 732
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 733
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->queryNetworkLock(III)V

    goto :goto_19

    .line 736
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->queryNetworkLock(II)V

    .line 738
    :goto_19
    return-void
.end method

.method public blacklist queryPhbStorageInfo(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 349
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 350
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 351
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->queryPhbStorageInfo(III)V

    goto :goto_19

    .line 354
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->queryPhbStorageInfo(II)V

    .line 356
    :goto_19
    return-void
.end method

.method public blacklist queryUPBAvailable(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "eftype"    # I
    .param p3, "fileIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 369
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 370
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 371
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->queryUPBAvailable(IIII)V

    goto :goto_19

    .line 374
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->queryUPBAvailable(III)V

    .line 376
    :goto_19
    return-void
.end method

.method public blacklist queryUPBCapability(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 566
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 567
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 568
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->queryUPBCapability(II)V

    goto :goto_19

    .line 571
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->queryUPBCapability(I)V

    .line 573
    :goto_19
    return-void
.end method

.method public blacklist readPhbEntry(IIII)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "type"    # I
    .param p3, "bIndex"    # I
    .param p4, "eIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 392
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 393
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 394
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->readPhbEntry(IIIII)V

    goto :goto_1d

    .line 397
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3, p4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->readPhbEntry(IIII)V

    .line 399
    :goto_1d
    return-void
.end method

.method public blacklist readPhoneBookEntryExt(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "index1"    # I
    .param p3, "index2"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 406
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 407
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 408
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->readPhoneBookEntryExt(IIII)V

    goto :goto_19

    .line 411
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->readPhoneBookEntryExt(III)V

    .line 413
    :goto_19
    return-void
.end method

.method public blacklist readUPBAasList(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "startIndex"    # I
    .param p3, "endIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 424
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 425
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 426
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->readUPBAasList(IIII)V

    goto :goto_19

    .line 429
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->readUPBAasList(III)V

    .line 431
    :goto_19
    return-void
.end method

.method public blacklist readUPBAnrEntry(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "adnIndex"    # I
    .param p3, "fileIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 442
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 443
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 444
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->readUPBAnrEntry(IIII)V

    goto :goto_19

    .line 447
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->readUPBAnrEntry(III)V

    .line 449
    :goto_19
    return-void
.end method

.method public blacklist readUPBEmailEntry(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "adnIndex"    # I
    .param p3, "fileIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 460
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 461
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 462
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->readUPBEmailEntry(IIII)V

    goto :goto_19

    .line 465
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->readUPBEmailEntry(III)V

    .line 467
    :goto_19
    return-void
.end method

.method public blacklist readUPBGasList(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "startIndex"    # I
    .param p3, "endIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 479
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 480
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 481
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->readUPBGasList(IIII)V

    goto :goto_19

    .line 484
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->readUPBGasList(III)V

    .line 486
    :goto_19
    return-void
.end method

.method public blacklist readUPBGrpEntry(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "adnIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 496
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 497
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 498
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->readUPBGrpEntry(III)V

    goto :goto_19

    .line 501
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->readUPBGrpEntry(II)V

    .line 503
    :goto_19
    return-void
.end method

.method public blacklist readUPBSneEntry(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "adnIndex"    # I
    .param p3, "fileIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 515
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 516
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 517
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->readUPBSneEntry(IIII)V

    goto :goto_19

    .line 520
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->readUPBSneEntry(III)V

    .line 522
    :goto_19
    return-void
.end method

.method public blacklist responseAcknowledgementMtk()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 113
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 114
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->responseAcknowledgementMtk()V

    goto :goto_18

    .line 116
    :cond_13
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->responseAcknowledgementMtk()V

    .line 118
    :goto_18
    return-void
.end method

.method public blacklist sendRsuRequest(ILcom/mediatek/internal/telephony/rsu/RsuRequestData;)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "rri"    # Lcom/mediatek/internal/telephony/rsu/RsuRequestData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 809
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 811
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_42

    .line 812
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;-><init>()V

    .line 814
    .local v0, "aidlRri":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;
    iget v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->opId:I

    iput v2, v0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;->opId:I

    .line 815
    iget v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->requestId:I

    iput v2, v0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;->requestId:I

    .line 816
    iget v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->requestType:I

    iput v2, v0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;->requestType:I

    .line 817
    iget v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveInt1:I

    iput v2, v0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;->reserveInt1:I

    .line 818
    iget v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveInt2:I

    iput v2, v0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;->reserveInt2:I

    .line 819
    iget-object v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->data:Ljava/lang/String;

    if-nez v2, :cond_2e

    move-object v2, v1

    goto :goto_30

    :cond_2e
    iget-object v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->data:Ljava/lang/String;

    :goto_30
    iput-object v2, v0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;->data:Ljava/lang/String;

    .line 820
    iget-object v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveString1:Ljava/lang/String;

    if-nez v2, :cond_37

    goto :goto_39

    :cond_37
    iget-object v1, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveString1:Ljava/lang/String;

    :goto_39
    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;->reserveString1:Ljava/lang/String;

    .line 821
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v2, 0x0

    invoke-interface {v1, p1, v0, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->sendRsuRequest(ILvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;I)V

    .line 823
    .end local v0    # "aidlRri":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuRequestInfo;
    goto :goto_73

    .line 824
    :cond_42
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;-><init>()V

    .line 826
    .local v0, "hidl3Rri":Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;
    iget v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->opId:I

    iput v2, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;->opId:I

    .line 827
    iget v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->requestId:I

    iput v2, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;->requestId:I

    .line 828
    iget v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->requestType:I

    iput v2, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;->requestType:I

    .line 829
    iget v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveInt1:I

    iput v2, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;->reserveInt1:I

    .line 830
    iget v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveInt2:I

    iput v2, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;->reserveInt2:I

    .line 831
    iget-object v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->data:Ljava/lang/String;

    if-nez v2, :cond_61

    move-object v2, v1

    goto :goto_63

    :cond_61
    iget-object v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->data:Ljava/lang/String;

    :goto_63
    iput-object v2, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;->data:Ljava/lang/String;

    .line 832
    iget-object v2, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveString1:Ljava/lang/String;

    if-nez v2, :cond_6a

    goto :goto_6c

    :cond_6a
    iget-object v1, p2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveString1:Ljava/lang/String;

    :goto_6c
    iput-object v1, v0, Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;->reserveString1:Ljava/lang/String;

    .line 833
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v1, p1, v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->sendRsuRequest(ILvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;)V

    .line 835
    .end local v0    # "hidl3Rri":Lvendor/mediatek/hardware/mtkradioex/V3_0/RsuRequestInfo;
    :goto_73
    return-void
.end method

.method public blacklist sendVsimNotification(IIII)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "transactionId"    # I
    .param p3, "eventId"    # I
    .param p4, "simType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 130
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 131
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 132
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->sendVsimNotification(IIIII)V

    goto :goto_1d

    .line 135
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3, p4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->sendVsimNotification(IIII)V

    .line 137
    :goto_1d
    return-void
.end method

.method public blacklist sendVsimOperation(IIIII[B)V
    .registers 16
    .param p1, "serial"    # I
    .param p2, "transactionId"    # I
    .param p3, "eventId"    # I
    .param p4, "message"    # I
    .param p5, "dataLength"    # I
    .param p6, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 151
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 152
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 153
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v8, 0x0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    invoke-interface/range {v1 .. v8}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->sendVsimOperation(IIIII[BI)V

    goto :goto_3a

    .line 156
    :cond_1a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 157
    .local v0, "arrList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_20
    array-length v2, p6

    if-ge v1, v2, :cond_2f

    .line 158
    aget-byte v2, p6, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 160
    .end local v1    # "i":I
    :cond_2f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, v0

    invoke-interface/range {v1 .. v7}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->sendVsimOperation(IIIIILjava/util/ArrayList;)V

    .line 163
    .end local v0    # "arrList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    :goto_3a
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;)Lcom/android/internal/telephony/HalVersion;
    .registers 8
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "sim"    # Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    .line 56
    const-string v0, "MtkRadioExSimProxy"

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 57
    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    .line 58
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mIsAidl:Z

    .line 61
    :try_start_9
    invoke-interface {p2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->getInterfaceVersion()I

    move-result v1

    .line 62
    .local v1, "version":I
    nop

    .line 64
    sget-object v2, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_4_0:Lcom/android/internal/telephony/HalVersion;

    .line 67
    .local v2, "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AIDL version="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", halVersion="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 69
    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_3a} :catch_3b

    .line 73
    .end local v1    # "version":I
    .end local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    :cond_3a
    goto :goto_52

    .line 71
    :catch_3b
    move-exception v1

    .line 72
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAidl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AIDL initialized mHalVersion="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object v0
.end method

.method public blacklist setNetworkLock(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 27
    .param p1, "serial"    # I
    .param p2, "category"    # I
    .param p3, "lockop"    # I
    .param p4, "password"    # Ljava/lang/String;
    .param p5, "data_imsi"    # Ljava/lang/String;
    .param p6, "gid1"    # Ljava/lang/String;
    .param p7, "gid2"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 751
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 753
    :cond_9
    const-string v1, ""

    if-nez p4, :cond_f

    move-object v6, v1

    goto :goto_11

    :cond_f
    move-object/from16 v6, p4

    .line 754
    .end local p4    # "password":Ljava/lang/String;
    .local v6, "password":Ljava/lang/String;
    :goto_11
    if-nez p5, :cond_15

    move-object v7, v1

    goto :goto_17

    :cond_15
    move-object/from16 v7, p5

    .line 755
    .end local p5    # "data_imsi":Ljava/lang/String;
    .local v7, "data_imsi":Ljava/lang/String;
    :goto_17
    if-nez p6, :cond_1b

    move-object v8, v1

    goto :goto_1d

    :cond_1b
    move-object/from16 v8, p6

    .line 756
    .end local p6    # "gid1":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    :goto_1d
    if-nez p7, :cond_21

    move-object v9, v1

    goto :goto_23

    :cond_21
    move-object/from16 v9, p7

    .line 758
    .end local p7    # "gid2":Ljava/lang/String;
    .local v9, "gid2":Ljava/lang/String;
    :goto_23
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_36

    .line 759
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v10, 0x0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-interface/range {v2 .. v10}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->setNetworkLock(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_48

    .line 762
    :cond_36
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move/from16 v12, p1

    move/from16 v13, p2

    move/from16 v14, p3

    move-object v15, v6

    move-object/from16 v16, v7

    move-object/from16 v17, v8

    move-object/from16 v18, v9

    invoke-interface/range {v11 .. v18}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setNetworkLock(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 765
    :goto_48
    return-void
.end method

.method public blacklist setPhoneBookMemStorage(ILjava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "storage"    # Ljava/lang/String;
    .param p3, "password"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 531
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 532
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 533
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 534
    invoke-static {p3}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 533
    const/4 v3, 0x0

    invoke-interface {v0, p1, v1, v2, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->setPhoneBookMemStorage(ILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_29

    .line 537
    :cond_1c
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 538
    invoke-static {p3}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 537
    invoke-interface {v0, p1, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setPhoneBookMemStorage(ILjava/lang/String;Ljava/lang/String;)V

    .line 540
    :goto_29
    return-void
.end method

.method public blacklist setPhonebookReady(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "ready"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 548
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 549
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 550
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->setPhonebookReady(III)V

    goto :goto_19

    .line 553
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setPhonebookReady(II)V

    .line 555
    :goto_19
    return-void
.end method

.method public blacklist setSimPower(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 251
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 252
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 253
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->setSimPower(III)V

    goto :goto_19

    .line 255
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setSimPower(II)V

    .line 257
    :goto_19
    return-void
.end method

.method public blacklist supplyDepersonalization(ILjava/lang/String;I)V
    .registers 7
    .param p1, "serial"    # I
    .param p2, "netpin"    # Ljava/lang/String;
    .param p3, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 773
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 775
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 776
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    .line 777
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 776
    const/4 v2, 0x0

    invoke-interface {v0, p1, v1, p3, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->supplyDepersonalization(ILjava/lang/String;II)V

    goto :goto_21

    .line 781
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 782
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 781
    invoke-interface {v0, p1, v1, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->supplyDepersonalization(ILjava/lang/String;I)V

    .line 785
    :goto_21
    return-void
.end method

.method public blacklist supplyDeviceNetworkDepersonalization(ILjava/lang/String;)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "pwd"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 792
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 794
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 795
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    .line 796
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 795
    const/4 v2, 0x0

    invoke-interface {v0, p1, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->supplyDeviceNetworkDepersonalization(ILjava/lang/String;I)V

    goto :goto_21

    .line 799
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 800
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->convertNullToEmptyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 799
    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->supplyDeviceNetworkDepersonalization(ILjava/lang/String;)V

    .line 802
    :goto_21
    return-void
.end method

.method public blacklist switchSimType(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 220
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 221
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->getInterfaceVersion()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1d

    .line 222
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->switchSimType(III)V

    .line 226
    return-void

    .line 224
    :cond_1d
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "switchSimType isn\'t supported before AIDL"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist writePhbEntry(ILcom/mediatek/internal/telephony/phb/PhbEntry;)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "entry"    # Lcom/mediatek/internal/telephony/phb/PhbEntry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 627
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 628
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 629
    nop

    .line 630
    invoke-direct {p0, p2}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->convertToAidlPhbEntryStructure(Lcom/mediatek/internal/telephony/phb/PhbEntry;)Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;

    move-result-object v0

    .line 631
    .local v0, "pes":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v2, 0x0

    invoke-interface {v1, p1, v0, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->writePhbEntry(ILvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;I)V

    .line 633
    .end local v0    # "pes":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryStructure;
    goto :goto_23

    .line 634
    :cond_19
    nop

    .line 635
    invoke-direct {p0, p2}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->convertToHalPhbEntryStructure(Lcom/mediatek/internal/telephony/phb/PhbEntry;)Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;

    move-result-object v0

    .line 636
    .local v0, "pes":Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v1, p1, v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->writePhbEntry(ILvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;)V

    .line 638
    .end local v0    # "pes":Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryStructure;
    :goto_23
    return-void
.end method

.method public blacklist writePhoneBookEntryExt(ILcom/mediatek/internal/telephony/phb/PBEntry;)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "entry"    # Lcom/mediatek/internal/telephony/phb/PBEntry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 688
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 689
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 690
    nop

    .line 691
    invoke-static {p2}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->convertToAidlPhbEntryExt(Lcom/mediatek/internal/telephony/phb/PBEntry;)Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;

    move-result-object v0

    .line 692
    .local v0, "pee":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v2, 0x0

    invoke-interface {v1, p1, v0, v2}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->writePhoneBookEntryExt(ILvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;I)V

    .line 694
    .end local v0    # "pee":Lvendor/mediatek/hardware/mtkradioex/sim/PhbEntryExt;
    goto :goto_23

    .line 695
    :cond_19
    nop

    .line 696
    invoke-static {p2}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->convertToHalPhbEntryExt(Lcom/mediatek/internal/telephony/phb/PBEntry;)Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;

    move-result-object v0

    .line 697
    .local v0, "pee":Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v1, p1, v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->writePhoneBookEntryExt(ILvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;)V

    .line 699
    .end local v0    # "pee":Lvendor/mediatek/hardware/mtkradioex/V3_0/PhbEntryExt;
    :goto_23
    return-void
.end method

.method public blacklist writeUPBGrpEntry(II[I)V
    .registers 8
    .param p1, "serial"    # I
    .param p2, "adnIndex"    # I
    .param p3, "grpIds"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 710
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 711
    :cond_7
    array-length v0, p3

    .line 712
    .local v0, "nLen":I
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, p3

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 713
    .local v1, "intList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_f
    array-length v3, p3

    if-ge v2, v3, :cond_1e

    .line 714
    aget v3, p3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 713
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 717
    .end local v2    # "i":I
    :cond_1e
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->isAidl()Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 718
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mSimProxyMtk:Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;

    const/4 v3, 0x0

    invoke-interface {v2, p1, p2, p3, v3}, Lvendor/mediatek/hardware/mtkradioex/sim/IMtkRadioExSim;->writeUPBGrpEntry(II[II)V

    goto :goto_30

    .line 721
    :cond_2b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExSimProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v2, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->writeUPBGrpEntry(IILjava/util/ArrayList;)V

    .line 723
    :goto_30
    return-void
.end method
