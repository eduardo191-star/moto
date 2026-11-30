.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;
.source "OatFile.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$NotAnOatFileException;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$StringTable;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader64Bit;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader32Bit;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatCDexFile;,
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexFile;
    }
.end annotation


# static fields
.field private static final ELF_MAGIC:[B

.field private static final OAT_MAGIC:[B


# instance fields
.field private final is64bit:Z

.field private final oatHeader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

.field private final opcodes:Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

.field private final vdexProvider:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;


# direct methods
.method static bridge synthetic -$$Nest$fgetis64bit(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->is64bit:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetoatHeader(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->oatHeader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetopcodes(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->opcodes:Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvdexProvider(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->vdexProvider:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetSections(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getSections()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetOAT_MAGIC()[B
    .registers 1

    .line 0
    sget-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->OAT_MAGIC:[B

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x4

    .line 59
    new-array v1, v0, [B

    fill-array-data v1, :array_10

    sput-object v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->ELF_MAGIC:[B

    .line 60
    new-array v0, v0, [B

    fill-array-data v0, :array_16

    sput-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->OAT_MAGIC:[B

    return-void

    :array_10
    .array-data 1
        0x7ft
        0x45t
        0x4ct
        0x46t
    .end array-data

    :array_16
    .array-data 1
        0x6ft
        0x61t
        0x74t
        0xat
    .end array-data
.end method

.method public constructor <init>([BLcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;)V
    .registers 6

    .line 82
    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;-><init>([B)V

    .line 84
    array-length v0, p1

    const/16 v1, 0x34

    if-lt v0, v1, :cond_87

    .line 88
    invoke-static {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->verifyMagic([B)V

    const/4 v0, 0x4

    .line 90
    aget-byte v0, p1, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    const/4 p1, 0x0

    .line 91
    iput-boolean p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->is64bit:Z

    goto :goto_1a

    :cond_15
    const/4 v2, 0x2

    if-ne v0, v2, :cond_70

    .line 93
    iput-boolean v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->is64bit:Z

    .line 99
    :goto_1a
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getSymbolTable()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    move-result-object p1

    .line 100
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->getSymbols()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_26
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;

    .line 101
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "oatdata"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 102
    new-instance p1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;->getFileOffset()I

    move-result v0

    invoke-direct {p1, p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;I)V

    goto :goto_49

    :cond_48
    const/4 p1, 0x0

    :goto_49
    if-eqz p1, :cond_68

    .line 110
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->oatHeader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

    .line 112
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->isValid()Z

    move-result v0

    if-eqz v0, :cond_60

    .line 116
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result p1

    invoke-static {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->forArtVersion(I)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    move-result-object p1

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->opcodes:Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    .line 117
    iput-object p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->vdexProvider:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;

    return-void

    .line 113
    :cond_60
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    const-string p1, "Invalid oat magic value"

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 108
    :cond_68
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    const-string p1, "Oat file has no oatdata symbol"

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 95
    :cond_70
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    const/4 p2, 0x5

    aget-byte p1, p1, p2

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Invalid word-size value: %x"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 85
    :cond_87
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$NotAnOatFileException;

    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$NotAnOatFileException;-><init>()V

    throw p0
.end method

.method public static fromInputStream(Ljava/io/InputStream;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;
    .registers 3

    .line 134
    invoke-virtual {p0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_2e

    const/4 v0, 0x4

    .line 137
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->mark(I)V

    .line 138
    new-array v0, v0, [B

    .line 140
    :try_start_c
    invoke-static {p0, v0}, Lcom/android/sdksandbox/tools/smali/util/InputStreamUtil;->readFully(Ljava/io/InputStream;[B)V
    :try_end_f
    .catch Ljava/io/EOFException; {:try_start_c .. :try_end_f} :catch_24
    .catchall {:try_start_c .. :try_end_f} :catchall_22

    .line 144
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 147
    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->verifyMagic([B)V

    .line 149
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 151
    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/util/InputStreamUtil;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 152
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-direct {v0, p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;-><init>([BLcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;)V

    return-object v0

    :catchall_22
    move-exception p1

    goto :goto_2a

    .line 142
    :catch_24
    :try_start_24
    new-instance p1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$NotAnOatFileException;

    invoke-direct {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$NotAnOatFileException;-><init>()V

    throw p1
    :try_end_2a
    .catchall {:try_start_24 .. :try_end_2a} :catchall_22

    .line 144
    :goto_2a
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 145
    throw p1

    .line 135
    :cond_2e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "InputStream must support mark"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getSections()Ljava/util/List;
    .registers 6

    .line 357
    iget-boolean v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->is64bit:Z

    if-eqz v0, :cond_17

    const/16 v0, 0x28

    .line 358
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readLongAsSmallUint(I)I

    move-result v0

    const/16 v1, 0x3a

    .line 359
    invoke-virtual {p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v1

    const/16 v2, 0x3c

    .line 360
    invoke-virtual {p0, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v2

    goto :goto_29

    :cond_17
    const/16 v0, 0x20

    .line 362
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    const/16 v1, 0x2e

    .line 363
    invoke-virtual {p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v1

    const/16 v2, 0x30

    .line 364
    invoke-virtual {p0, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v2

    :goto_29
    mul-int v3, v1, v2

    add-int/2addr v3, v0

    .line 367
    iget-object v4, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    array-length v4, v4

    if-gt v3, v4, :cond_37

    .line 371
    new-instance v3, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;

    invoke-direct {v3, p0, v2, v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$3;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;III)V

    return-object v3

    .line 368
    :cond_37
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    const-string v0, "The ELF section headers extend past the end of the file"

    invoke-direct {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getSymbolTable()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;
    .registers 5

    .line 391
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getSections()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;

    .line 392
    invoke-virtual {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;->getType()I

    move-result v2

    const/16 v3, 0xb

    if-ne v2, v3, :cond_8

    .line 393
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-direct {v0, p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;)V

    return-object v0

    .line 396
    :cond_22
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;

    const-string v0, "Oat file has no symbol table"

    invoke-direct {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$InvalidOatFileException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static verifyMagic([B)V
    .registers 4

    const/4 v0, 0x0

    .line 121
    :goto_1
    sget-object v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->ELF_MAGIC:[B

    array-length v2, v1

    if-ge v0, v2, :cond_15

    .line 122
    aget-byte v2, p0, v0

    aget-byte v1, v1, v0

    if-ne v2, v1, :cond_f

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 123
    :cond_f
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$NotAnOatFileException;

    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$NotAnOatFileException;-><init>()V

    throw p0

    :cond_15
    return-void
.end method


# virtual methods
.method public getDexEntryNames()Ljava/util/List;
    .registers 2

    .line 202
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$2;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)V

    return-object v0
.end method

.method public getDexFiles()Ljava/util/List;
    .registers 2

    .line 184
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$1;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$1;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;)V

    return-object v0
.end method

.method public getEntry(Ljava/lang/String;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;
    .registers 5

    .line 221
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile-IA;)V

    .line 222
    :cond_6
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_1d

    .line 223
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->next()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 224
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;->getEntryName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    return-object p0

    :cond_1d
    return-object v1
.end method

.method public bridge synthetic getEntry(Ljava/lang/String;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
    .registers 2

    .line 58
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getEntry(Ljava/lang/String;)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;

    move-result-object p0

    return-object p0
.end method

.method public getOatVersion()I
    .registers 1

    .line 156
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->oatHeader:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getVersion()I

    move-result p0

    return p0
.end method

.method public isSupportedVersion()I
    .registers 2

    .line 160
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result p0

    const/16 v0, 0x38

    if-ge p0, v0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    const/16 v0, 0xb2

    if-gt p0, v0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x2

    return p0
.end method
