.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;
.super Ljava/util/AbstractList;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getSections()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

.field final synthetic val$entryCount:I

.field final synthetic val$entrySize:I

.field final synthetic val$offset:I


# direct methods
.method constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;III)V
    .registers 5

    .line 371
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entryCount:I

    iput p3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->val$offset:I

    iput p4, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entrySize:I

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;
    .registers 5

    if-ltz p1, :cond_2a

    .line 373
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entryCount:I

    if-ge p1, v0, :cond_2a

    .line 376
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->-$$Nest$fgetis64bit(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 377
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader64Bit;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->val$offset:I

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entrySize:I

    mul-int/2addr p1, p0

    add-int/2addr v2, p1

    invoke-direct {v0, v1, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader64Bit;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;I)V

    return-object v0

    .line 379
    :cond_1c
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader32Bit;

    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->val$offset:I

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entrySize:I

    mul-int/2addr p1, p0

    add-int/2addr v2, p1

    invoke-direct {v0, v1, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader32Bit;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;I)V

    return-object v0

    .line 374
    :cond_2a
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 371
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->get(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .registers 1

    .line 384
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entryCount:I

    return p0
.end method
