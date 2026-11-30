.class public Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseCallSiteReference;
.source "DexBackedCallSiteReference.java"


# instance fields
.field public final callSiteIdOffset:I

.field public final callSiteIndex:I

.field private callSiteOffset:I

.field public final dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V
    .registers 4

    .line 56
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/reference/BaseCallSiteReference;-><init>()V

    const/4 v0, -0x1

    .line 54
    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    .line 57
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 58
    iput p2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    .line 59
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getCallSiteSection()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result p1

    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIdOffset:I

    return-void
.end method

.method private getCallSiteIterator()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;
    .registers 2

    .line 151
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteOffset()I

    move-result p0

    invoke-static {v0, p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->newOrEmpty(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object p0

    return-object p0
.end method

.method private getCallSiteOffset()I
    .registers 3

    .line 155
    iget v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    if-gez v0, :cond_12

    .line 156
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIdOffset:I

    invoke-virtual {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    iput v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    .line 158
    :cond_12
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    return p0
.end method


# virtual methods
.method public getExtraArguments()Ljava/util/List;
    .registers 4

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 130
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object p0

    .line 131
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_2f

    .line 134
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    if-ne v1, v2, :cond_17

    goto :goto_2e

    .line 138
    :cond_17
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 139
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 140
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 142
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v1

    :goto_24
    if-eqz v1, :cond_2e

    .line 144
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v1

    goto :goto_24

    :cond_2e
    :goto_2e
    return-object v0

    .line 132
    :cond_2f
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Invalid call site item: must contain at least 3 entries."

    invoke-direct {p0, v1, v0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodHandle()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;
    .registers 4

    .line 71
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    .line 72
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_3c

    .line 76
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    .line 78
    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x16

    if-ne v1, v2, :cond_22

    .line 83
    check-cast v0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    return-object p0

    .line 79
    :cond_22
    new-instance v1, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    .line 81
    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid encoded value type (%d) for the first item in call site %d"

    invoke-direct {v1, v0, p0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    .line 73
    :cond_3c
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Invalid call site item: must contain at least 3 entries."

    invoke-direct {p0, v1, v0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodName()Ljava/lang/String;
    .registers 4

    .line 89
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_3b

    .line 94
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 95
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    .line 97
    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x17

    if-ne v1, v2, :cond_21

    .line 102
    check-cast v0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/StringEncodedValue;

    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 98
    :cond_21
    new-instance v1, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    .line 100
    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid encoded value type (%d) for the second item in call site %d"

    invoke-direct {v1, v0, p0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    .line 91
    :cond_3b
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Invalid call site item: must contain at least 3 entries."

    invoke-direct {p0, v1, v0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodProto()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;
    .registers 4

    .line 108
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    .line 109
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_3e

    .line 113
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 114
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 115
    invoke-virtual {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    .line 117
    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_24

    .line 122
    check-cast v0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    return-object p0

    .line 118
    :cond_24
    new-instance v1, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    .line 120
    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid encoded value type (%d) for the second item in call site %d"

    invoke-direct {v1, v0, p0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    .line 110
    :cond_3e
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Invalid call site item: must contain at least 3 entries."

    invoke-direct {p0, v1, v0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 65
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "call_site_%d"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
