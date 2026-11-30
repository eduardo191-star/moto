.class public Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;
.super Ljava/io/Writer;
.source "DexFormattedWriter.java"


# instance fields
.field protected final writer:Ljava/io/Writer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 70
    const-class v0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;)V
    .registers 2

    .line 74
    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    return-void
.end method


# virtual methods
.method public append(C)Ljava/io/Writer;
    .registers 2

    .line 458
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->append(C)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    .registers 2

    .line 450
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Ljava/io/Writer;
    .registers 4

    .line 454
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .registers 2

    .line 70
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->append(C)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .registers 2

    .line 70
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .registers 4

    .line 70
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->append(Ljava/lang/CharSequence;II)Ljava/io/Writer;

    move-result-object p0

    return-object p0
.end method

.method public close()V
    .registers 1

    .line 466
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0}, Ljava/io/Writer;->close()V

    return-void
.end method

.method public flush()V
    .registers 1

    .line 462
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public write(I)V
    .registers 2

    .line 430
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method public write(Ljava/lang/String;)V
    .registers 2

    .line 442
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .registers 4

    .line 446
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public write([C)V
    .registers 2

    .line 434
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write([C)V

    return-void
.end method

.method public write([CII)V
    .registers 4

    .line 438
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/Writer;->write([CII)V

    return-void
.end method

.method protected writeAnnotation(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;)V
    .registers 5

    .line 373
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, "Annotation["

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 374
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    .line 376
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;->getElements()Ljava/util/Set;

    move-result-object p1

    .line 377
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;

    .line 378
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 379
    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 380
    iget-object v1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v2, 0x3d

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(I)V

    .line 381
    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/AnnotationElement;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeEncodedValue(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)V

    goto :goto_16

    .line 384
    :cond_3f
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 p1, 0x5d

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method protected writeArray(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/ArrayEncodedValue;)V
    .registers 6

    .line 391
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, "Array["

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 394
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/ArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    if-eqz v0, :cond_20

    const/4 v0, 0x0

    goto :goto_27

    .line 398
    :cond_20
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 400
    :goto_27
    invoke-virtual {p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeEncodedValue(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)V

    goto :goto_10

    .line 403
    :cond_2b
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 p1, 0x5d

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method public writeCallSite(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/CallSiteReference;)V
    .registers 6

    .line 161
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/CallSiteReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 162
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 163
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/CallSiteReference;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    .line 164
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 165
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/CallSiteReference;->getMethodProto()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeMethodProtoDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;)V

    .line 167
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/CallSiteReference;->getExtraArguments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;

    .line 168
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v3, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 169
    invoke-virtual {p0, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeEncodedValue(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)V

    goto :goto_2b

    .line 171
    :cond_40
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, ")@"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 172
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object v0

    .line 173
    invoke-interface {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_60

    .line 176
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeMethodDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 174
    :cond_60
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "The linker method handle for a call site must be of type invoke-static"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected writeClass(Ljava/lang/CharSequence;)V
    .registers 9

    .line 220
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    const/4 v0, 0x1

    move v1, v0

    move v2, v1

    .line 224
    :goto_d
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/16 v4, 0x3b

    const-string v5, "Invalid type string: %s"

    if-ge v1, v3, :cond_68

    .line 225
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/16 v6, 0x2f

    if-ne v3, v6, :cond_42

    if-eq v1, v2, :cond_34

    .line 233
    invoke-interface {p1, v2, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 234
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v2, v1, 0x1

    goto :goto_65

    .line 229
    :cond_34
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 230
    invoke-static {v5, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_42
    if-ne v3, v4, :cond_65

    if-eq v1, v2, :cond_57

    .line 242
    invoke-interface {p1, v2, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 243
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(I)V

    goto :goto_68

    .line 238
    :cond_57
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 239
    invoke-static {v5, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_65
    :goto_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 248
    :cond_68
    :goto_68
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p0

    sub-int/2addr p0, v0

    if-ne v1, p0, :cond_76

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    if-ne p0, v4, :cond_76

    return-void

    .line 249
    :cond_76
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 250
    invoke-static {v5, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public writeEncodedValue(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)V
    .registers 6

    .line 304
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    const-string v1, "0x%x"

    if-eqz v0, :cond_111

    const/4 v2, 0x6

    if-eq v0, v2, :cond_f9

    const/4 v2, 0x2

    if-eq v0, v2, :cond_e1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_c9

    const/4 v2, 0x4

    if-eq v0, v2, :cond_b1

    const/16 v1, 0x10

    if-eq v0, v1, :cond_a1

    const/16 v1, 0x11

    if-eq v0, v1, :cond_91

    packed-switch v0, :pswitch_data_12a

    .line 365
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unknown encoded value type"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 306
    :pswitch_27
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/BooleanEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/BooleanEncodedValue;->getValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 362
    :pswitch_37
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string p1, "null"

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 335
    :pswitch_3f
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeAnnotation(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;)V

    return-void

    .line 338
    :pswitch_45
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/ArrayEncodedValue;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeArray(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/ArrayEncodedValue;)V

    return-void

    .line 347
    :pswitch_4b
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EnumEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EnumEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeFieldDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 350
    :pswitch_55
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeMethodDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 344
    :pswitch_5f
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/FieldEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/FieldEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeFieldDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 353
    :pswitch_69
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/TypeEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/TypeEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void

    .line 341
    :pswitch_73
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/StringEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    return-void

    .line 359
    :pswitch_7d
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeMethodHandle(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;)V

    return-void

    .line 356
    :pswitch_87
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeMethodProtoDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;)V

    return-void

    .line 332
    :cond_91
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/DoubleEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/DoubleEncodedValue;->getValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 329
    :cond_a1
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/FloatEncodedValue;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/FloatEncodedValue;->getValue()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 321
    :cond_b1
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/IntEncodedValue;

    .line 322
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 321
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 313
    :cond_c9
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/CharEncodedValue;

    .line 314
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/CharEncodedValue;->getValue()C

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 313
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 317
    :cond_e1
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/ShortEncodedValue;

    .line 318
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/ShortEncodedValue;->getValue()S

    move-result p1

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 317
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 325
    :cond_f9
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;

    .line 326
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 325
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    .line 309
    :cond_111
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/ByteEncodedValue;

    .line 310
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/ByteEncodedValue;->getValue()B

    move-result p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 309
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_12a
    .packed-switch 0x15
        :pswitch_87
        :pswitch_7d
        :pswitch_73
        :pswitch_69
        :pswitch_5f
        :pswitch_55
        :pswitch_4b
        :pswitch_45
        :pswitch_3f
        :pswitch_37
        :pswitch_27
    .end packed-switch
.end method

.method public writeFieldDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;)V
    .registers 4

    .line 124
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    .line 125
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 126
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 127
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 128
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public writeMethodDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;)V
    .registers 4

    .line 82
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    .line 83
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 84
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeSimpleName(Ljava/lang/CharSequence;)V

    .line 85
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 86
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 87
    invoke-virtual {p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    goto :goto_24

    .line 89
    :cond_34
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 90
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public writeMethodHandle(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;)V
    .registers 4

    .line 146
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v1

    invoke-static {v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/MethodHandleType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 149
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    .line 150
    instance-of v0, p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    if-eqz v0, :cond_22

    .line 151
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeMethodDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 153
    :cond_22
    check-cast p1, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeFieldDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;)V

    return-void
.end method

.method public writeMethodProtoDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;)V
    .registers 4

    .line 112
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 113
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 114
    invoke-virtual {p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    goto :goto_f

    .line 116
    :cond_1f
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 117
    invoke-interface {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public writeQuotedString(Ljava/lang/CharSequence;)V
    .registers 8

    .line 270
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    .line 272
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 273
    :goto_c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_97

    .line 274
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x20

    const/16 v4, 0x7f

    if-lt v2, v3, :cond_33

    if-ge v2, v4, :cond_33

    const/16 v3, 0x27

    const/16 v4, 0x5c

    if-eq v2, v3, :cond_28

    if-eq v2, v1, :cond_28

    if-ne v2, v4, :cond_2d

    .line 278
    :cond_28
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(I)V

    .line 280
    :cond_2d
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v3, v2}, Ljava/io/Writer;->write(I)V

    goto :goto_93

    :cond_33
    if-gt v2, v4, :cond_5a

    const/16 v3, 0x9

    if-eq v2, v3, :cond_52

    const/16 v3, 0xa

    if-eq v2, v3, :cond_4a

    const/16 v3, 0xd

    if-eq v2, v3, :cond_42

    goto :goto_5a

    .line 285
    :cond_42
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v3, "\\r"

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_93

    .line 284
    :cond_4a
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v3, "\\n"

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_93

    .line 286
    :cond_52
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v3, "\\t"

    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_93

    .line 290
    :cond_5a
    :goto_5a
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    const-string v4, "\\u"

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 291
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    shr-int/lit8 v4, v2, 0xc

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(I)V

    .line 292
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    shr-int/lit8 v4, v2, 0x8

    and-int/lit8 v4, v4, 0xf

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(I)V

    .line 293
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    shr-int/lit8 v4, v2, 0x4

    and-int/lit8 v4, v4, 0xf

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/io/Writer;->write(I)V

    .line 294
    iget-object v3, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    and-int/lit8 v2, v2, 0xf

    invoke-static {v2, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v2

    invoke-virtual {v3, v2}, Ljava/io/Writer;->write(I)V

    :goto_93
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_c

    .line 297
    :cond_97
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(I)V

    return-void
.end method

.method protected writeSimpleName(Ljava/lang/CharSequence;)V
    .registers 2

    .line 261
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, p1}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    return-void
.end method

.method public writeType(Ljava/lang/CharSequence;)V
    .registers 6

    const/4 v0, 0x0

    .line 183
    :goto_1
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-string v2, "Invalid type string: %s"

    if-ge v0, v1, :cond_78

    .line 184
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v3, 0x4c

    if-ne v1, v3, :cond_1d

    .line 186
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-interface {p1, v0, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeClass(Ljava/lang/CharSequence;)V

    return-void

    :cond_1d
    const/16 v3, 0x5b

    if-ne v1, v3, :cond_29

    .line 189
    iget-object v2, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {v2, v1}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_29
    const/16 v3, 0x5a

    if-eq v1, v3, :cond_5c

    const/16 v3, 0x42

    if-eq v1, v3, :cond_5c

    const/16 v3, 0x53

    if-eq v1, v3, :cond_5c

    const/16 v3, 0x43

    if-eq v1, v3, :cond_5c

    const/16 v3, 0x49

    if-eq v1, v3, :cond_5c

    const/16 v3, 0x4a

    if-eq v1, v3, :cond_5c

    const/16 v3, 0x46

    if-eq v1, v3, :cond_5c

    const/16 v3, 0x44

    if-eq v1, v3, :cond_5c

    const/16 v3, 0x56

    if-ne v1, v3, :cond_4e

    goto :goto_5c

    .line 207
    :cond_4e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 208
    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 199
    :cond_5c
    :goto_5c
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writer:Ljava/io/Writer;

    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(I)V

    .line 201
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    if-ne v0, p0, :cond_6a

    return-void

    .line 202
    :cond_6a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 203
    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 213
    :cond_78
    new-instance p0, Ljava/lang/IllegalArgumentException;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 214
    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
