.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;
.super Ljava/lang/Object;
.source "OatFile.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DexEntryIterator"
.end annotation


# instance fields
.field index:I

.field offset:I

.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;


# direct methods
.method private constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)V
    .registers 3

    .line 613
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 614
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->index:I

    .line 615
    invoke-static {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$fgetoatHeader(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getDexListStart()I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)V

    return-void
.end method


# virtual methods
.method public getSize()I
    .registers 3

    const/4 v0, 0x0

    .line 687
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 688
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->next()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;

    move-result-object v1

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    return v0
.end method

.method public hasNext()Z
    .registers 2

    .line 618
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->index:I

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$fgetoatHeader(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getDexFileCount()I

    move-result p0

    if-ge v0, p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public next()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;
    .registers 7

    .line 623
    :goto_0
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f0

    .line 624
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    invoke-virtual {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    .line 625
    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 628
    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v3, v3, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    const-string v4, "US-ASCII"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-direct {v2, v3, v1, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 629
    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x4

    .line 631
    iput v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 633
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    .line 634
    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 637
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v1

    const/16 v3, 0x57

    if-lt v1, v3, :cond_5f

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$fgetvdexProvider(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;

    move-result-object v1

    if-eqz v1, :cond_5f

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$fgetvdexProvider(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;->getVdex()[B

    move-result-object v1

    if-eqz v1, :cond_5f

    .line 638
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$fgetvdexProvider(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;->getVdex()[B

    move-result-object v1

    goto :goto_6d

    .line 640
    :cond_5f
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v3, v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 641
    invoke-static {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$fgetoatHeader(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

    move-result-object v1

    invoke-static {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->-$$Nest$fgetheaderOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;)I

    move-result v1

    add-int/2addr v0, v1

    move-object v1, v3

    .line 644
    :goto_6d
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v4, 0x4b

    if-lt v3, v4, :cond_7d

    .line 645
    iget v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 647
    :cond_7d
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v5, 0x49

    if-lt v3, v5, :cond_8d

    .line 648
    iget v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 650
    :cond_8d
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v5, 0x83

    if-lt v3, v5, :cond_9d

    .line 651
    iget v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 653
    :cond_9d
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v5, 0x7f

    if-lt v3, v5, :cond_ad

    .line 654
    iget v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 656
    :cond_ad
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v5, 0x87

    if-lt v3, v5, :cond_bd

    .line 657
    iget v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x8

    iput v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 659
    :cond_bd
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    if-ge v3, v4, :cond_d4

    .line 661
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    add-int/lit8 v4, v0, 0x60

    invoke-virtual {v3, v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v3

    .line 662
    iget v4, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    mul-int/lit8 v3, v3, 0x4

    add-int/2addr v4, v3

    iput v4, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 665
    :cond_d4
    iget v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->index:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->index:I

    .line 667
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v4, 0x8a

    if-lt v3, v4, :cond_e8

    if-nez v0, :cond_e8

    goto/16 :goto_0

    .line 672
    :cond_e8
    new-instance v3, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-direct {v3, p0, v2, v1, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;Ljava/lang/String;[BI)V

    return-object v3

    :cond_f0
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 1

    .line 613
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->next()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;

    move-result-object p0

    return-object p0
.end method

.method public remove()V
    .registers 1

    .line 678
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
