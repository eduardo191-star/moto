.class public Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;
.super Ljava/lang/Object;
.source "Opcodes.java"


# instance fields
.field public final api:I

.field public final artVersion:I

.field private final opcodeValues:Ljava/util/EnumMap;

.field private final opcodesByName:Ljava/util/HashMap;

.field private final opcodesByValue:[Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;


# direct methods
.method private constructor <init>(II)V
    .registers 9

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 51
    new-array v0, v0, [Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;

    iput-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->opcodesByValue:[Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;

    const/16 v0, 0x15

    if-lt p1, v0, :cond_16

    .line 85
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->api:I

    .line 86
    invoke-static {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/VersionMap;->mapApiToArtVersion(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->artVersion:I

    goto :goto_29

    :cond_16
    if-ltz p2, :cond_25

    const/16 v0, 0x27

    if-ge p2, v0, :cond_25

    .line 88
    invoke-static {p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/VersionMap;->mapArtVersionToApi(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->api:I

    .line 89
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->artVersion:I

    goto :goto_29

    .line 91
    :cond_25
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->api:I

    .line 92
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->artVersion:I

    .line 95
    :goto_29
    new-instance p1, Ljava/util/EnumMap;

    const-class p2, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;

    invoke-direct {p1, p2}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->opcodeValues:Ljava/util/EnumMap;

    .line 96
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->opcodesByName:Ljava/util/HashMap;

    .line 99
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->isArt()Z

    move-result p1

    if-eqz p1, :cond_42

    .line 100
    iget p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->artVersion:I

    goto :goto_44

    .line 102
    :cond_42
    iget p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->api:I

    .line 105
    :goto_44
    invoke-static {}, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;->values()[Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;

    move-result-object p2

    array-length v0, p2

    const/4 v1, 0x0

    :goto_4a
    if-ge v1, v0, :cond_86

    aget-object v2, p2, v1

    .line 108
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->isArt()Z

    move-result v3

    if-eqz v3, :cond_57

    .line 109
    iget-object v3, v2, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;->artVersionToValueMap:Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;

    goto :goto_59

    .line 111
    :cond_57
    iget-object v3, v2, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;->apiToValueMap:Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;

    .line 114
    :goto_59
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;->get(Ljava/lang/Comparable;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Short;

    if-eqz v3, :cond_83

    .line 116
    iget-object v4, v2, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;->format:Lcom/android/sdksandbox/tools/smali/dexlib2/Format;

    iget-boolean v4, v4, Lcom/android/sdksandbox/tools/smali/dexlib2/Format;->isPayloadFormat:Z

    if-nez v4, :cond_73

    .line 117
    iget-object v4, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->opcodesByValue:[Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;

    invoke-virtual {v3}, Ljava/lang/Short;->shortValue()S

    move-result v5

    aput-object v2, v4, v5

    .line 119
    :cond_73
    iget-object v4, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->opcodeValues:Ljava/util/EnumMap;

    invoke-virtual {v4, v2, v3}, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->opcodesByName:Ljava/util/HashMap;

    iget-object v4, v2, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcode;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_83
    add-int/lit8 v1, v1, 0x1

    goto :goto_4a

    :cond_86
    return-void
.end method

.method public static forApi(I)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;
    .registers 3

    .line 57
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    const/4 v1, -0x1

    invoke-direct {v0, p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;-><init>(II)V

    return-object v0
.end method

.method public static forArtVersion(I)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;
    .registers 3

    .line 62
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    const/4 v1, -0x1

    invoke-direct {v0, v1, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;-><init>(II)V

    return-object v0
.end method

.method public static forDexVersion(I)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;
    .registers 4

    .line 67
    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/VersionMap;->mapDexVersionToApi(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_d

    .line 71
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    invoke-direct {p0, v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;-><init>(II)V

    return-object p0

    .line 69
    :cond_d
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported dex version "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getDefault()Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;
    .registers 1

    const/16 v0, 0x14

    .line 80
    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->forApi(I)Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public isArt()Z
    .registers 2

    .line 153
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/Opcodes;->artVersion:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method
