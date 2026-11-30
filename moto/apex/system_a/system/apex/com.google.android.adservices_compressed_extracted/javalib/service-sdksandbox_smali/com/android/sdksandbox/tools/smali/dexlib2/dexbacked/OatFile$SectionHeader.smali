.class abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;
.super Ljava/lang/Object;
.source "OatFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "SectionHeader"
.end annotation


# instance fields
.field protected final offset:I

.field final synthetic this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;I)V
    .registers 3

    .line 416
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;->offset:I

    return-void
.end method


# virtual methods
.method public abstract getAddress()J
.end method

.method public abstract getEntrySize()I
.end method

.method public abstract getLink()I
.end method

.method public abstract getOffset()I
.end method

.method public abstract getSize()I
.end method

.method public getType()I
    .registers 2

    .line 418
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;->this$0:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;->offset:I

    add-int/lit8 p0, p0, 0x4

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readInt(I)I

    move-result p0

    return p0
.end method
