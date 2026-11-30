.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
.super Ljava/lang/Object;
.source "DexBackedDexFile.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/DexFile;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;
    }
.end annotation


# instance fields
.field private callSiteSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

.field private final classCount:I

.field private classSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

.field private final classStartOffset:I

.field private final dataBuffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

.field private final dexBuffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

.field private final fieldCount:I

.field private fieldSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

.field private final fieldStartOffset:I

.field private final fileSize:I

.field private final hiddenApiRestrictionsOffset:I

.field private final mapOffset:I

.field private final methodCount:I

.field private methodHandleSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

.field private methodSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

.field private final methodStartOffset:I

.field private final opcodes:Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

.field private final protoCount:I

.field private protoSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

.field private final protoStartOffset:I

.field private final stringCount:I

.field private stringSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

.field private final stringStartOffset:I

.field private final typeCount:I

.field private typeSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

.field private final typeStartOffset:I


# direct methods
.method static bridge synthetic -$$Nest$fgetclassCount(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetclassStartOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classStartOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdataBuffer(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdexBuffer(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfieldCount(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetfieldStartOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldStartOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmapOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->mapOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmethodCount(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmethodStartOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodStartOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetprotoCount(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetprotoStartOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoStartOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstringCount(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstringStartOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringStartOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettypeCount(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettypeStartOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeStartOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mreadHiddenApiRestrictionsOffset(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->readHiddenApiRestrictionsOffset(I)I

    move-result p0

    return p0
.end method

.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;[BI)V
    .registers 5

    const/4 v0, 0x0

    .line 185
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;[BIZ)V

    return-void
.end method

.method protected constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;[BIZ)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 95
    invoke-direct/range {v0 .. v5}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;[BIZI)V

    return-void
.end method

.method protected constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;[BIZI)V
    .registers 9

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 319
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    .line 357
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$6;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$6;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    .line 393
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 419
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 445
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$9;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$9;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 472
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$10;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$10;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 499
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$11;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$11;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->callSiteSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 530
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodHandleSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 103
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    invoke-direct {v0, p2, p3}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;-><init>([BI)V

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    .line 104
    new-instance v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBaseDataOffset()I

    move-result v2

    add-int/2addr v2, p3

    invoke-direct {v1, p2, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;-><init>([BI)V

    iput-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    .line 106
    invoke-virtual {p0, p2, p3, p4}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getVersion([BIZ)I

    move-result p2

    if-nez p1, :cond_5b

    .line 109
    invoke-virtual {p0, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDefaultOpcodes(I)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    move-result-object p1

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->opcodes:Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    goto :goto_5d

    .line 111
    :cond_5b
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->opcodes:Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    :goto_5d
    add-int/lit8 p1, p5, 0x20

    .line 114
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fileSize:I

    add-int/lit8 p1, p5, 0x38

    .line 115
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringCount:I

    add-int/lit8 p1, p5, 0x3c

    .line 116
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringStartOffset:I

    add-int/lit8 p1, p5, 0x40

    .line 117
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeCount:I

    add-int/lit8 p1, p5, 0x44

    .line 118
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeStartOffset:I

    add-int/lit8 p1, p5, 0x48

    .line 119
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoCount:I

    add-int/lit8 p1, p5, 0x4c

    .line 120
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoStartOffset:I

    add-int/lit8 p1, p5, 0x50

    .line 121
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldCount:I

    add-int/lit8 p1, p5, 0x54

    .line 122
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldStartOffset:I

    add-int/lit8 p1, p5, 0x58

    .line 123
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodCount:I

    add-int/lit8 p1, p5, 0x5c

    .line 124
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodStartOffset:I

    add-int/lit8 p1, p5, 0x60

    .line 125
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classCount:I

    add-int/lit8 p1, p5, 0x64

    .line 126
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classStartOffset:I

    add-int/lit8 p1, p5, 0x34

    .line 127
    invoke-virtual {v0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->mapOffset:I

    const p1, 0xf000

    .line 129
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMapItemForSection(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/MapItem;

    move-result-object p1

    const/4 p3, 0x0

    if-eqz p1, :cond_de

    .line 131
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/MapItem;->getOffset()I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    goto :goto_e0

    .line 133
    :cond_de
    iput p3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    :goto_e0
    const/16 p0, 0x29

    if-lt p2, p0, :cond_eb

    add-int/lit8 p0, p5, 0x74

    .line 138
    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    goto :goto_ec

    :cond_eb
    move p0, p3

    :goto_ec
    if-ne p0, p5, :cond_ef

    return-void

    .line 141
    :cond_ef
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$InvalidFile;

    const-string p1, "Unexpected container offset in header"

    new-array p2, p3, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil$InvalidFile;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private readHiddenApiRestrictionsOffset(I)I
    .registers 5

    .line 567
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 571
    :cond_6
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    add-int/lit8 v0, v0, 0x4

    mul-int/lit8 p1, p1, 0x4

    add-int/2addr v0, p1

    invoke-virtual {v2, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readInt(I)I

    move-result p1

    if-nez p1, :cond_14

    return v1

    .line 579
    :cond_14
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    add-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public getBaseDataOffset()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;
    .registers 1

    .line 173
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    return-object p0
.end method

.method public getCallSiteSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .registers 1

    .line 527
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->callSiteSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getDataBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;
    .registers 1

    .line 177
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    return-object p0
.end method

.method protected getDefaultOpcodes(I)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;
    .registers 2

    .line 169
    invoke-static {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->forDexVersion(I)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    move-result-object p0

    return-object p0
.end method

.method public getFieldSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .registers 1

    .line 416
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getFileSize()I
    .registers 1

    .line 157
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fileSize:I

    return p0
.end method

.method public getMapItemForSection(I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/MapItem;
    .registers 4

    .line 294
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMapItems()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/MapItem;

    .line 295
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/MapItem;->getType()I

    move-result v1

    if-ne v1, p1, :cond_8

    return-object v0

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMapItems()Ljava/util/List;
    .registers 3

    .line 277
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->mapOffset:I

    invoke-virtual {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    .line 279
    new-instance v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$4;

    invoke-direct {v1, p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$4;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object v1
.end method

.method public getMethodHandleSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .registers 1

    .line 558
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodHandleSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getMethodSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .registers 1

    .line 442
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getProtoSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .registers 1

    .line 469
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getStringSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;
    .registers 1

    .line 354
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    return-object p0
.end method

.method public getTypeSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;
    .registers 1

    .line 390
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeSection:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    return-object p0
.end method

.method protected getVersion([BIZ)I
    .registers 4

    if-eqz p3, :cond_7

    .line 162
    invoke-static {p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/DexUtil;->verifyDexHeader([BI)I

    move-result p0

    return p0

    .line 164
    :cond_7
    invoke-static {p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getVersion([BI)I

    move-result p0

    return p0
.end method
