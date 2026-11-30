.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEncodedValue;
.super Ljava/lang/Object;
.source "DexBackedEncodedValue.java"


# direct methods
.method public static readFrom(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;
    .registers 10

    .line 55
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v0

    .line 58
    :try_start_4
    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readUbyte()I

    move-result v1

    and-int/lit8 v2, v1, 0x1f

    ushr-int/lit8 v1, v1, 0x5

    const/4 v3, 0x0

    if-eqz v2, :cond_fb

    const/4 v4, 0x6

    const/4 v5, 0x7

    const/4 v6, 0x1

    if-eq v2, v4, :cond_ed

    const/4 v4, 0x2

    if-eq v2, v4, :cond_de

    const/4 v4, 0x3

    if-eq v2, v4, :cond_cf

    const/4 v7, 0x4

    if-eq v2, v7, :cond_c1

    const/16 v7, 0x10

    if-eq v2, v7, :cond_af

    const/16 v7, 0x11

    if-eq v2, v7, :cond_9d

    packed-switch v2, :pswitch_data_118

    .line 120
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    const-string p1, "Invalid encoded_value type: 0x%x"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :catch_38
    move-exception p0

    goto/16 :goto_109

    .line 111
    :pswitch_3b
    invoke-static {v1, v6}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    if-ne v1, v6, :cond_41

    move v3, v6

    .line 112
    :cond_41
    invoke-static {v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->forBoolean(Z)Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    move-result-object p0

    return-object p0

    .line 108
    :pswitch_46
    invoke-static {v1, v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 109
    sget-object p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableNullEncodedValue;->INSTANCE:Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableNullEncodedValue;

    return-object p0

    .line 105
    :pswitch_4c
    invoke-static {v1, v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 106
    new-instance v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;

    invoke-direct {v1, p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)V

    return-object v1

    .line 102
    :pswitch_55
    invoke-static {v1, v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 103
    new-instance v1, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;

    invoke-direct {v1, p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)V

    return-object v1

    .line 99
    :pswitch_5e
    invoke-static {v1, v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 100
    new-instance v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEnumEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedEnumEncodedValue;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 96
    :pswitch_67
    invoke-static {v1, v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 97
    new-instance v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodEncodedValue;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 93
    :pswitch_70
    invoke-static {v1, v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 94
    new-instance v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedFieldEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedFieldEncodedValue;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 90
    :pswitch_79
    invoke-static {v1, v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 91
    new-instance v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedTypeEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedTypeEncodedValue;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 87
    :pswitch_82
    invoke-static {v1, v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 88
    new-instance v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedStringEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedStringEncodedValue;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 114
    :pswitch_8b
    invoke-static {v1, v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 115
    new-instance v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodHandleEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodHandleEncodedValue;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 117
    :pswitch_94
    invoke-static {v1, v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 118
    new-instance v2, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodTypeEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedMethodTypeEncodedValue;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 83
    :cond_9d
    invoke-static {v1, v5}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 84
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableDoubleEncodedValue;

    add-int/2addr v1, v6

    .line 85
    invoke-virtual {p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSizedRightExtendedLong(I)J

    move-result-wide v1

    .line 84
    invoke-static {v1, v2}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableDoubleEncodedValue;-><init>(D)V

    return-object p0

    .line 79
    :cond_af
    invoke-static {v1, v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 80
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableFloatEncodedValue;

    add-int/2addr v1, v6

    .line 81
    invoke-virtual {p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSizedRightExtendedInt(I)I

    move-result p1

    .line 80
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableFloatEncodedValue;-><init>(F)V

    return-object p0

    .line 73
    :cond_c1
    invoke-static {v1, v4}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 74
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableIntEncodedValue;

    add-int/2addr v1, v6

    invoke-virtual {p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSizedInt(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableIntEncodedValue;-><init>(I)V

    return-object p0

    .line 70
    :cond_cf
    invoke-static {v1, v6}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 71
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableCharEncodedValue;

    add-int/2addr v1, v6

    invoke-virtual {p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSizedSmallUint(I)I

    move-result p1

    int-to-char p1, p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableCharEncodedValue;-><init>(C)V

    return-object p0

    .line 67
    :cond_de
    invoke-static {v1, v6}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 68
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableShortEncodedValue;

    add-int/2addr v1, v6

    invoke-virtual {p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSizedInt(I)I

    move-result p1

    int-to-short p1, p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableShortEncodedValue;-><init>(S)V

    return-object p0

    .line 76
    :cond_ed
    invoke-static {v1, v5}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 77
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableLongEncodedValue;

    add-int/2addr v1, v6

    invoke-virtual {p1, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readSizedLong(I)J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableLongEncodedValue;-><init>(J)V

    return-object p0

    .line 64
    :cond_fb
    invoke-static {v1, v3}, Lcom/android/sdksandbox/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 65
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableByteEncodedValue;

    invoke-virtual {p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readByte()I

    move-result p1

    int-to-byte p1, p1

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableByteEncodedValue;-><init>(B)V
    :try_end_108
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_108} :catch_38

    return-object p0

    .line 123
    :goto_109
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Error while reading encoded value at offset 0x%x"

    invoke-static {p0, v0, p1}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->withContext(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    move-result-object p0

    throw p0

    :pswitch_data_118
    .packed-switch 0x15
        :pswitch_94
        :pswitch_8b
        :pswitch_82
        :pswitch_79
        :pswitch_70
        :pswitch_67
        :pswitch_5e
        :pswitch_55
        :pswitch_4c
        :pswitch_46
        :pswitch_3b
    .end packed-switch
.end method

.method public static skipFrom(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)V
    .registers 5

    .line 128
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v0

    .line 131
    :try_start_4
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->readUbyte()I

    move-result v1

    and-int/lit8 v2, v1, 0x1f

    if-eqz v2, :cond_46

    const/4 v3, 0x6

    if-eq v2, v3, :cond_3e

    const/4 v3, 0x2

    if-eq v2, v3, :cond_3e

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3e

    const/4 v3, 0x4

    if-eq v2, v3, :cond_3e

    const/16 v3, 0x10

    if-eq v2, v3, :cond_3e

    const/16 v3, 0x11

    if-eq v2, v3, :cond_3e

    packed-switch v2, :pswitch_data_5a

    .line 164
    new-instance p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    const-string v1, "Invalid encoded_value type: 0x%x"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :catch_33
    move-exception p0

    goto :goto_4a

    :pswitch_35
    return-void

    .line 158
    :pswitch_36
    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->skipFrom(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)V

    return-void

    .line 155
    :pswitch_3a
    invoke-static {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;->skipFrom(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;)V

    return-void

    :cond_3e
    :pswitch_3e
    ushr-int/lit8 v1, v1, 0x5

    add-int/lit8 v1, v1, 0x1

    .line 152
    invoke-virtual {p0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->moveRelative(I)V

    return-void

    .line 136
    :cond_46
    invoke-virtual {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexReader;->skipByte()V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_49} :catch_33

    return-void

    .line 168
    :goto_4a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 167
    const-string v1, "Error while skipping encoded value at offset 0x%x"

    invoke-static {p0, v1, v0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->withContext(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    move-result-object p0

    throw p0

    nop

    :pswitch_data_5a
    .packed-switch 0x15
        :pswitch_3e
        :pswitch_3e
        :pswitch_3e
        :pswitch_3e
        :pswitch_3e
        :pswitch_3e
        :pswitch_3e
        :pswitch_3a
        :pswitch_36
        :pswitch_35
        :pswitch_35
    .end packed-switch
.end method
