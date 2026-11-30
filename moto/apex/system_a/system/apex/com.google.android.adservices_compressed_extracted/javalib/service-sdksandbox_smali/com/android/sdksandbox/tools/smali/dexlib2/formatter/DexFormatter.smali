.class public Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;
.super Ljava/lang/Object;
.source "DexFormatter.java"


# static fields
.field public static final INSTANCE:Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 50
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;

    invoke-direct {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;-><init>()V

    sput-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->INSTANCE:Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCallSite(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/CallSiteReference;)Ljava/lang/String;
    .registers 3

    .line 122
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 124
    :try_start_5
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeCallSite(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/CallSiteReference;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_c} :catch_11

    .line 128
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 126
    :catch_11
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getEncodedValue(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)Ljava/lang/String;
    .registers 3

    .line 152
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 154
    :try_start_5
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeEncodedValue(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_c} :catch_11

    .line 158
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 156
    :catch_11
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getFieldDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;)Ljava/lang/String;
    .registers 3

    .line 92
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 94
    :try_start_5
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeFieldDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_c} :catch_11

    .line 98
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 96
    :catch_11
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;)Ljava/lang/String;
    .registers 3

    .line 62
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 64
    :try_start_5
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeMethodDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_c} :catch_11

    .line 68
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 66
    :catch_11
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodHandle(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Ljava/lang/String;
    .registers 3

    .line 112
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 114
    :try_start_5
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeMethodHandle(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_c} :catch_11

    .line 118
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 116
    :catch_11
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodProtoDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;)Ljava/lang/String;
    .registers 3

    .line 82
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 84
    :try_start_5
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeMethodProtoDescriptor(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_c} :catch_11

    .line 88
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 86
    :catch_11
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getType(Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 3

    .line 132
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 134
    :try_start_5
    invoke-virtual {p0, v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_c} :catch_11

    .line 138
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 136
    :catch_11
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getWriter(Ljava/io/Writer;)Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;
    .registers 2

    .line 58
    new-instance p0, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;

    invoke-direct {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/formatter/DexFormattedWriter;-><init>(Ljava/io/Writer;)V

    return-object p0
.end method
