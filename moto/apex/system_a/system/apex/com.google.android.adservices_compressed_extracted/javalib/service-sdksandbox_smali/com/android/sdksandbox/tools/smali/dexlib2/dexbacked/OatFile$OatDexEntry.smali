.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;
.super Ljava/lang/Object;
.source "OatFile.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OatDexEntry"
.end annotation


# instance fields
.field public final buf:[B

.field public final dexOffset:I

.field public final entryName:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;Ljava/lang/String;[BI)V
    .registers 5

    .line 575
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 576
    iput-object p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->entryName:Ljava/lang/String;

    .line 577
    iput-object p3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->buf:[B

    .line 578
    iput p4, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->dexOffset:I

    return-void
.end method


# virtual methods
.method public getDexFile()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
    .registers 4

    .line 582
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->buf:[B

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->dexOffset:I

    invoke-static {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/CDexBackedDexFile;->isCdex([BI)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 583
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatCDexFile;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->buf:[B

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->dexOffset:I

    invoke-direct {v0, v1, v2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatCDexFile;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;[BI)V

    return-object v0

    .line 586
    :cond_16
    :try_start_16
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->buf:[B

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->dexOffset:I

    invoke-static {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil;->verifyDexHeader([BI)I
    :try_end_1d
    .catch Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_16 .. :try_end_1d} :catch_29

    .line 596
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexFile;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->buf:[B

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->dexOffset:I

    invoke-direct {v0, v1, v2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexFile;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;[BI)V

    return-object v0

    :catch_29
    move-exception v0

    .line 588
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v1

    const/16 v2, 0x57

    if-lt v1, v2, :cond_42

    .line 589
    new-instance v1, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->entryName:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, "Could not locate the embedded dex file %s. Is the vdex file missing?"

    invoke-direct {v1, v0, v2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    .line 592
    :cond_42
    new-instance v1, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;

    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->entryName:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, "The embedded dex file %s does not appear to be a valid dex file."

    invoke-direct {v1, v0, v2, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1
.end method

.method public bridge synthetic getDexFile()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/DexFile;
    .registers 1

    .line 570
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->getDexFile()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    move-result-object p0

    return-object p0
.end method

.method public getEntryName()Ljava/lang/String;
    .registers 1

    .line 603
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->entryName:Ljava/lang/String;

    return-object p0
.end method
