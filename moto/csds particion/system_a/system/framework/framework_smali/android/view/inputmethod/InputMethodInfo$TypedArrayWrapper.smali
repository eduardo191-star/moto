.class public final Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
.super Ljava/lang/Object;
.source "InputMethodInfo.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/view/inputmethod/InputMethodInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TypedArrayWrapper"
.end annotation


# instance fields
.field private final blacklist mIsReadingSubtype:Z

.field private final blacklist mReadTracker:Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;

.field private final blacklist mTypedArray:Landroid/content/res/TypedArray;


# direct methods
.method private constructor blacklist <init>(Landroid/content/res/TypedArray;Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;Z)V
    .registers 4
    .param p1, "wrapped"    # Landroid/content/res/TypedArray;
    .param p2, "readTracker"    # Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;
    .param p3, "isReadingSubtype"    # Z

    .line 1202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1203
    iput-object p1, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mTypedArray:Landroid/content/res/TypedArray;

    .line 1204
    iput-object p2, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mReadTracker:Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;

    .line 1205
    iput-boolean p3, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mIsReadingSubtype:Z

    .line 1206
    return-void
.end method

.method public static blacklist createForMethod(Landroid/content/res/TypedArray;Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;)Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    .registers 4
    .param p0, "wrapped"    # Landroid/content/res/TypedArray;
    .param p1, "readTracker"    # Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;

    .line 1181
    new-instance v0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;-><init>(Landroid/content/res/TypedArray;Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;Z)V

    return-object v0
.end method

.method public static blacklist createForSubtype(Landroid/content/res/TypedArray;Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;)Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;
    .registers 4
    .param p0, "wrapped"    # Landroid/content/res/TypedArray;
    .param p1, "readTracker"    # Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;

    .line 1195
    new-instance v0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;-><init>(Landroid/content/res/TypedArray;Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;Z)V

    return-object v0
.end method

.method private blacklist getMaxLength(I)I
    .registers 4
    .param p1, "index"    # I

    .line 1262
    iget-boolean v0, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mIsReadingSubtype:Z

    const v1, 0x7fffffff

    if-eqz v0, :cond_8

    .line 1264
    return v1

    .line 1266
    :cond_8
    sparse-switch p1, :sswitch_data_10

    .line 1274
    goto :goto_e

    .line 1271
    :sswitch_c
    const/16 v1, 0x3e8

    .line 1266
    :goto_e
    return v1

    nop

    :sswitch_data_10
    .sparse-switch
        0x2 -> :sswitch_c
        0xe -> :sswitch_c
    .end sparse-switch
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2

    .line 1257
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mTypedArray:Landroid/content/res/TypedArray;

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 1258
    return-void
.end method

.method public blacklist getBoolean(IZ)Z
    .registers 6
    .param p1, "index"    # I
    .param p2, "defaultValue"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1236
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mTypedArray:Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-nez v0, :cond_9

    .line 1237
    return p2

    .line 1239
    :cond_9
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mTypedArray:Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1, p2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    .line 1240
    .local v0, "ret":Z
    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mReadTracker:Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;->-$$Nest$monReadBytes(Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;I)V

    .line 1241
    return v0
.end method

.method public blacklist getInt(II)I
    .registers 6
    .param p1, "index"    # I
    .param p2, "defaultValue"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1211
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mTypedArray:Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-nez v0, :cond_9

    .line 1212
    return p2

    .line 1214
    :cond_9
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mTypedArray:Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    .line 1215
    .local v0, "ret":I
    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mReadTracker:Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;->-$$Nest$monReadBytes(Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;I)V

    .line 1216
    return v0
.end method

.method public blacklist getResourceId(II)I
    .registers 6
    .param p1, "index"    # I
    .param p2, "defaultValue"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1247
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mTypedArray:Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-nez v0, :cond_9

    .line 1248
    return p2

    .line 1250
    :cond_9
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mTypedArray:Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1, p2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    .line 1251
    .local v0, "ret":I
    iget-object v1, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mReadTracker:Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;->-$$Nest$monReadBytes(Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;I)V

    .line 1252
    return v0
.end method

.method public blacklist getString(I)Ljava/lang/String;
    .registers 7
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 1222
    iget-object v0, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mTypedArray:Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1223
    .local v0, "ret":Ljava/lang/String;
    invoke-direct {p0, p1}, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->getMaxLength(I)I

    move-result v1

    .line 1224
    .local v1, "maxLen":I
    if-eqz v0, :cond_32

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v2, v1, :cond_13

    goto :goto_32

    .line 1225
    :cond_13
    new-instance v2, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "String resources in input method exceed the length limit of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " characters"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1229
    :cond_32
    :goto_32
    iget-object v2, p0, Landroid/view/inputmethod/InputMethodInfo$TypedArrayWrapper;->mReadTracker:Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;

    if-nez v0, :cond_38

    const/4 v3, 0x0

    goto :goto_3e

    :cond_38
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    :goto_3e
    invoke-static {v2, v3}, Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;->-$$Nest$monReadBytes(Landroid/view/inputmethod/InputMethodInfo$MetadataReadBytesTracker;I)V

    .line 1230
    return-object v0
.end method
