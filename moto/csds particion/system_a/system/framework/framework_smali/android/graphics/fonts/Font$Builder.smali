.class public final Landroid/graphics/fonts/Font$Builder;
.super Ljava/lang/Object;
.source "Font.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/graphics/fonts/Font;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mAxes:[Landroid/graphics/fonts/FontVariationAxis;

.field private blacklist mBuffer:Ljava/nio/ByteBuffer;

.field private blacklist mException:Ljava/io/IOException;

.field private blacklist mFile:Ljava/io/File;

.field private blacklist mFont:Landroid/graphics/fonts/Font;

.field private blacklist mItalic:I

.field private blacklist mLocaleList:Ljava/lang/String;

.field private blacklist mTtcIndex:I

.field private blacklist mWeight:I


# direct methods
.method public constructor whitelist <init>(Landroid/content/res/AssetManager;Ljava/lang/String;)V
    .registers 5
    .param p1, "am"    # Landroid/content/res/AssetManager;
    .param p2, "path"    # Ljava/lang/String;

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    const-string v0, ""

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mLocaleList:Ljava/lang/String;

    .line 84
    const/4 v0, -0x1

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 85
    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    .line 86
    const/4 v1, 0x0

    iput v1, p0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    .line 87
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    .line 184
    const/4 v1, 0x1

    :try_start_13
    invoke-static {p1, p2, v1, v0}, Landroid/graphics/fonts/Font$Builder;->createBuffer(Landroid/content/res/AssetManager;Ljava/lang/String;ZI)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mBuffer:Ljava/nio/ByteBuffer;
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_19} :catch_1a

    .line 187
    goto :goto_1d

    .line 185
    :catch_1a
    move-exception v0

    .line 186
    .local v0, "e":Ljava/io/IOException;
    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mException:Ljava/io/IOException;

    .line 188
    .end local v0    # "e":Ljava/io/IOException;
    :goto_1d
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/res/AssetManager;Ljava/lang/String;ZI)V
    .registers 6
    .param p1, "am"    # Landroid/content/res/AssetManager;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "isAsset"    # Z
    .param p4, "cookie"    # I

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    const-string v0, ""

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mLocaleList:Ljava/lang/String;

    .line 84
    const/4 v0, -0x1

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 85
    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    .line 86
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    .line 87
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    .line 202
    :try_start_12
    invoke-static {p1, p2, p3, p4}, Landroid/graphics/fonts/Font$Builder;->createBuffer(Landroid/content/res/AssetManager;Ljava/lang/String;ZI)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mBuffer:Ljava/nio/ByteBuffer;
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_18} :catch_19

    .line 205
    goto :goto_1c

    .line 203
    :catch_19
    move-exception v0

    .line 204
    .local v0, "e":Ljava/io/IOException;
    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mException:Ljava/io/IOException;

    .line 206
    .end local v0    # "e":Ljava/io/IOException;
    :goto_1c
    return-void
.end method

.method public constructor whitelist <init>(Landroid/content/res/Resources;I)V
    .registers 8
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "resId"    # I

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    const-string v0, ""

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mLocaleList:Ljava/lang/String;

    .line 84
    const/4 v0, -0x1

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 85
    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    .line 86
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    .line 87
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    .line 217
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 218
    .local v1, "value":Landroid/util/TypedValue;
    const/4 v2, 0x1

    invoke-virtual {p1, p2, v1, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 219
    iget-object v2, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    if-nez v2, :cond_3a

    .line 220
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " not found"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mException:Ljava/io/IOException;

    .line 221
    return-void

    .line 223
    :cond_3a
    iget-object v2, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 224
    .local v2, "str":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".xml"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_67

    .line 225
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " must be font file."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mException:Ljava/io/IOException;

    .line 226
    return-void

    .line 230
    :cond_67
    :try_start_67
    invoke-virtual {p1}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    iget v4, v1, Landroid/util/TypedValue;->assetCookie:I

    invoke-static {v3, v2, v0, v4}, Landroid/graphics/fonts/Font$Builder;->createBuffer(Landroid/content/res/AssetManager;Ljava/lang/String;ZI)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mBuffer:Ljava/nio/ByteBuffer;
    :try_end_73
    .catch Ljava/io/IOException; {:try_start_67 .. :try_end_73} :catch_74

    .line 233
    goto :goto_77

    .line 231
    :catch_74
    move-exception v0

    .line 232
    .local v0, "e":Ljava/io/IOException;
    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mException:Ljava/io/IOException;

    .line 234
    .end local v0    # "e":Ljava/io/IOException;
    :goto_77
    return-void
.end method

.method public constructor whitelist <init>(Landroid/graphics/fonts/Font;)V
    .registers 3
    .param p1, "font"    # Landroid/graphics/fonts/Font;

    .line 241
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    const-string v0, ""

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mLocaleList:Ljava/lang/String;

    .line 84
    const/4 v0, -0x1

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 85
    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    .line 86
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    .line 87
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    .line 242
    iput-object p1, p0, Landroid/graphics/fonts/Font$Builder;->mFont:Landroid/graphics/fonts/Font;

    .line 244
    invoke-virtual {p1}, Landroid/graphics/fonts/Font;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    .line 245
    invoke-virtual {p1}, Landroid/graphics/fonts/Font;->getStyle()Landroid/graphics/fonts/FontStyle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/fonts/FontStyle;->getWeight()I

    move-result v0

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 246
    invoke-virtual {p1}, Landroid/graphics/fonts/Font;->getStyle()Landroid/graphics/fonts/FontStyle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/fonts/FontStyle;->getSlant()I

    move-result v0

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    .line 247
    invoke-virtual {p1}, Landroid/graphics/fonts/Font;->getAxes()[Landroid/graphics/fonts/FontVariationAxis;

    move-result-object v0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    .line 248
    invoke-virtual {p1}, Landroid/graphics/fonts/Font;->getFile()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mFile:Ljava/io/File;

    .line 249
    invoke-virtual {p1}, Landroid/graphics/fonts/Font;->getTtcIndex()I

    move-result v0

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    .line 250
    return-void
.end method

.method public constructor whitelist <init>(Landroid/os/ParcelFileDescriptor;)V
    .registers 8
    .param p1, "fd"    # Landroid/os/ParcelFileDescriptor;

    .line 155
    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/graphics/fonts/Font$Builder;-><init>(Landroid/os/ParcelFileDescriptor;JJ)V

    .line 156
    return-void
.end method

.method public constructor whitelist <init>(Landroid/os/ParcelFileDescriptor;JJ)V
    .registers 13
    .param p1, "fd"    # Landroid/os/ParcelFileDescriptor;
    .param p2, "offset"    # J
    .param p4, "size"    # J

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    const-string v0, ""

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mLocaleList:Ljava/lang/String;

    .line 84
    const/4 v0, -0x1

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 85
    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    .line 86
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    .line 87
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    .line 167
    :try_start_12
    new-instance v0, Ljava/io/FileInputStream;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_1b} :catch_49

    .line 168
    .local v0, "fis":Ljava/io/FileInputStream;
    :try_start_1b
    invoke-virtual {v0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 169
    .local v1, "fc":Ljava/nio/channels/FileChannel;
    const-wide/16 v2, -0x1

    cmp-long v2, p4, v2

    if-nez v2, :cond_2c

    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v2
    :try_end_29
    .catchall {:try_start_1b .. :try_end_29} :catchall_3f

    sub-long/2addr v2, p2

    move-wide v5, v2

    goto :goto_2d

    :cond_2c
    move-wide v5, p4

    .line 170
    .end local p4    # "size":J
    .local v5, "size":J
    :goto_2d
    :try_start_2d
    sget-object v2, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    move-wide v3, p2

    invoke-virtual/range {v1 .. v6}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p4

    iput-object p4, p0, Landroid/graphics/fonts/Font$Builder;->mBuffer:Ljava/nio/ByteBuffer;
    :try_end_36
    .catchall {:try_start_2d .. :try_end_36} :catchall_3c

    .line 171
    .end local v1    # "fc":Ljava/nio/channels/FileChannel;
    :try_start_36
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_39} :catch_3a

    .line 173
    .end local v0    # "fis":Ljava/io/FileInputStream;
    goto :goto_4e

    .line 171
    :catch_3a
    move-exception p4

    goto :goto_4c

    .line 167
    .restart local v0    # "fis":Ljava/io/FileInputStream;
    :catchall_3c
    move-exception v1

    move-wide p4, v5

    goto :goto_40

    .end local v5    # "size":J
    .restart local p4    # "size":J
    :catchall_3f
    move-exception v1

    :goto_40
    :try_start_40
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_48

    :catchall_44
    move-exception v2

    :try_start_45
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/graphics/fonts/Font$Builder;
    .end local p1    # "fd":Landroid/os/ParcelFileDescriptor;
    .end local p2    # "offset":J
    .end local p4    # "size":J
    :goto_48
    throw v1
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_49} :catch_49

    .line 171
    .end local v0    # "fis":Ljava/io/FileInputStream;
    .restart local p0    # "this":Landroid/graphics/fonts/Font$Builder;
    .restart local p1    # "fd":Landroid/os/ParcelFileDescriptor;
    .restart local p2    # "offset":J
    .restart local p4    # "size":J
    :catch_49
    move-exception v0

    move-wide v5, p4

    move-object p4, v0

    .line 172
    .restart local v5    # "size":J
    .local p4, "e":Ljava/io/IOException;
    :goto_4c
    iput-object p4, p0, Landroid/graphics/fonts/Font$Builder;->mException:Ljava/io/IOException;

    .line 174
    .end local p4    # "e":Ljava/io/IOException;
    :goto_4e
    return-void
.end method

.method public constructor whitelist <init>(Ljava/io/File;)V
    .registers 9
    .param p1, "path"    # Ljava/io/File;

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    const-string v0, ""

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mLocaleList:Ljava/lang/String;

    .line 84
    const/4 v0, -0x1

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 85
    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    .line 86
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    .line 87
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    .line 139
    const-string/jumbo v0, "path can not be null"

    invoke-static {p1, v0}, Lcom/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    :try_start_18
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1d} :catch_3d

    .line 141
    .local v0, "fis":Ljava/io/FileInputStream;
    :try_start_1d
    invoke-virtual {v0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    .line 142
    .local v1, "fc":Ljava/nio/channels/FileChannel;
    sget-object v2, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v5

    const-wide/16 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v2

    iput-object v2, p0, Landroid/graphics/fonts/Font$Builder;->mBuffer:Ljava/nio/ByteBuffer;
    :try_end_2f
    .catchall {:try_start_1d .. :try_end_2f} :catchall_33

    .line 143
    .end local v1    # "fc":Ljava/nio/channels/FileChannel;
    :try_start_2f
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_3d

    .line 145
    .end local v0    # "fis":Ljava/io/FileInputStream;
    goto :goto_40

    .line 140
    .restart local v0    # "fis":Ljava/io/FileInputStream;
    :catchall_33
    move-exception v1

    :try_start_34
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_3c

    :catchall_38
    move-exception v2

    :try_start_39
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/graphics/fonts/Font$Builder;
    .end local p1    # "path":Ljava/io/File;
    :goto_3c
    throw v1
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3d} :catch_3d

    .line 143
    .end local v0    # "fis":Ljava/io/FileInputStream;
    .restart local p0    # "this":Landroid/graphics/fonts/Font$Builder;
    .restart local p1    # "path":Ljava/io/File;
    :catch_3d
    move-exception v0

    .line 144
    .local v0, "e":Ljava/io/IOException;
    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mException:Ljava/io/IOException;

    .line 146
    .end local v0    # "e":Ljava/io/IOException;
    :goto_40
    iput-object p1, p0, Landroid/graphics/fonts/Font$Builder;->mFile:Ljava/io/File;

    .line 147
    return-void
.end method

.method public constructor blacklist <init>(Ljava/io/File;Ljava/lang/String;)V
    .registers 3
    .param p1, "path"    # Ljava/io/File;
    .param p2, "localeList"    # Ljava/lang/String;

    .line 129
    invoke-direct {p0, p1}, Landroid/graphics/fonts/Font$Builder;-><init>(Ljava/io/File;)V

    .line 130
    iput-object p2, p0, Landroid/graphics/fonts/Font$Builder;->mLocaleList:Ljava/lang/String;

    .line 131
    return-void
.end method

.method public constructor whitelist <init>(Ljava/nio/ByteBuffer;)V
    .registers 4
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    const-string v0, ""

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mLocaleList:Ljava/lang/String;

    .line 84
    const/4 v0, -0x1

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 85
    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    .line 86
    const/4 v0, 0x0

    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    .line 87
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    .line 99
    const-string v0, "buffer can not be null"

    invoke-static {p1, v0}, Lcom/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 104
    iput-object p1, p0, Landroid/graphics/fonts/Font$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    .line 105
    return-void

    .line 101
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Only direct buffer can be used as the source of font data."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor blacklist <init>(Ljava/nio/ByteBuffer;Ljava/io/File;Ljava/lang/String;)V
    .registers 4
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "path"    # Ljava/io/File;
    .param p3, "localeList"    # Ljava/lang/String;

    .line 115
    invoke-direct {p0, p1}, Landroid/graphics/fonts/Font$Builder;-><init>(Ljava/nio/ByteBuffer;)V

    .line 116
    iput-object p2, p0, Landroid/graphics/fonts/Font$Builder;->mFile:Ljava/io/File;

    .line 117
    iput-object p3, p0, Landroid/graphics/fonts/Font$Builder;->mLocaleList:Ljava/lang/String;

    .line 118
    return-void
.end method

.method public static blacklist createBuffer(Landroid/content/res/AssetManager;Ljava/lang/String;ZI)Ljava/nio/ByteBuffer;
    .registers 12
    .param p0, "am"    # Landroid/content/res/AssetManager;
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "isAsset"    # Z
    .param p3, "cookie"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 266
    const-string v0, "assetManager can not be null"

    invoke-static {p0, v0}, Lcom/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    const-string/jumbo v0, "path can not be null"

    invoke-static {p1, v0}, Lcom/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    if-eqz p2, :cond_14

    .line 273
    :try_start_d
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    .local v0, "assetFD":Landroid/content/res/AssetFileDescriptor;
    goto :goto_1f

    .line 286
    .end local v0    # "assetFD":Landroid/content/res/AssetFileDescriptor;
    :catch_12
    move-exception v0

    goto :goto_47

    .line 274
    :cond_14
    if-lez p3, :cond_1b

    .line 275
    invoke-virtual {p0, p3, p1}, Landroid/content/res/AssetManager;->openNonAssetFd(ILjava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    .restart local v0    # "assetFD":Landroid/content/res/AssetFileDescriptor;
    goto :goto_1f

    .line 277
    .end local v0    # "assetFD":Landroid/content/res/AssetFileDescriptor;
    :cond_1b
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->openNonAssetFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    .line 280
    .restart local v0    # "assetFD":Landroid/content/res/AssetFileDescriptor;
    :goto_1f
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->createInputStream()Ljava/io/FileInputStream;

    move-result-object v1
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_23} :catch_12

    .line 281
    .local v1, "fis":Ljava/io/FileInputStream;
    :try_start_23
    invoke-virtual {v1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    .line 282
    .local v2, "fc":Ljava/nio/channels/FileChannel;
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v4

    .line 283
    .local v4, "startOffset":J
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v6

    .line 284
    .local v6, "declaredLength":J
    sget-object v3, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    invoke-virtual/range {v2 .. v7}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v3
    :try_end_35
    .catchall {:try_start_23 .. :try_end_35} :catchall_3b

    .line 285
    if-eqz v1, :cond_3a

    :try_start_37
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_3a} :catch_12

    .line 284
    :cond_3a
    return-object v3

    .line 280
    .end local v2    # "fc":Ljava/nio/channels/FileChannel;
    .end local v4    # "startOffset":J
    .end local v6    # "declaredLength":J
    :catchall_3b
    move-exception v2

    if-eqz v1, :cond_46

    :try_start_3e
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception v3

    :try_start_43
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "am":Landroid/content/res/AssetManager;
    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "isAsset":Z
    .end local p3    # "cookie":I
    :cond_46
    :goto_46
    throw v2
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_47} :catch_12

    .line 290
    .end local v0    # "assetFD":Landroid/content/res/AssetFileDescriptor;
    .end local v1    # "fis":Ljava/io/FileInputStream;
    .restart local p0    # "am":Landroid/content/res/AssetManager;
    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "isAsset":Z
    .restart local p3    # "cookie":I
    :goto_47
    const/4 v0, 0x3

    if-eqz p2, :cond_4f

    invoke-virtual {p0, p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;I)Ljava/io/InputStream;

    move-result-object v0

    goto :goto_53

    .line 291
    :cond_4f
    invoke-virtual {p0, p3, p1, v0}, Landroid/content/res/AssetManager;->openNonAsset(ILjava/lang/String;I)Ljava/io/InputStream;

    move-result-object v0

    :goto_53
    nop

    .line 293
    .local v0, "assetStream":Ljava/io/InputStream;
    :try_start_54
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v1

    .line 294
    .local v1, "capacity":I
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 295
    .local v2, "buffer":Ljava/nio/ByteBuffer;
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 296
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v4

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v5

    invoke-virtual {v0, v3, v4, v5}, Ljava/io/InputStream;->read([BII)I

    .line 298
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v3
    :try_end_76
    .catchall {:try_start_54 .. :try_end_76} :catchall_99

    const/4 v4, -0x1

    if-ne v3, v4, :cond_80

    .line 302
    nop

    .line 303
    if-eqz v0, :cond_7f

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 302
    :cond_7f
    return-object v2

    .line 299
    :cond_80
    :try_start_80
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to access full contents of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "assetStream":Ljava/io/InputStream;
    .end local p0    # "am":Landroid/content/res/AssetManager;
    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "isAsset":Z
    .end local p3    # "cookie":I
    throw v3
    :try_end_99
    .catchall {:try_start_80 .. :try_end_99} :catchall_99

    .line 290
    .end local v1    # "capacity":I
    .end local v2    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v0    # "assetStream":Ljava/io/InputStream;
    .restart local p0    # "am":Landroid/content/res/AssetManager;
    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "isAsset":Z
    .restart local p3    # "cookie":I
    :catchall_99
    move-exception v1

    if-eqz v0, :cond_a4

    :try_start_9c
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_9f
    .catchall {:try_start_9c .. :try_end_9f} :catchall_a0

    goto :goto_a4

    :catchall_a0
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a4
    :goto_a4
    throw v1
.end method

.method private static native blacklist nAddAxis(JIF)V
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method private static native blacklist nBuild(JLjava/nio/ByteBuffer;Ljava/lang/String;Ljava/lang/String;IZI)J
.end method

.method private static native blacklist nClone(JJIZI)J
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private static native blacklist nInitBuilder()J
.end method


# virtual methods
.method public whitelist build()Landroid/graphics/fonts/Font;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 449
    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/graphics/fonts/Font$Builder;->mException:Ljava/io/IOException;

    if-nez v1, :cond_bb

    .line 452
    iget v1, v0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eq v1, v3, :cond_10

    iget v1, v0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    if-ne v1, v3, :cond_3b

    .line 453
    :cond_10
    iget-object v1, v0, Landroid/graphics/fonts/Font$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    iget v4, v0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    iget-object v5, v0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    invoke-static {v1, v4, v5}, Landroid/graphics/fonts/FontFileUtil;->analyzeStyle(Ljava/nio/ByteBuffer;I[Landroid/graphics/fonts/FontVariationAxis;)I

    move-result v1

    .line 454
    .local v1, "packed":I
    invoke-static {v1}, Landroid/graphics/fonts/FontFileUtil;->isSuccess(I)Z

    move-result v4

    if-eqz v4, :cond_35

    .line 455
    iget v4, v0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    if-ne v4, v3, :cond_2a

    .line 456
    invoke-static {v1}, Landroid/graphics/fonts/FontFileUtil;->unpackWeight(I)I

    move-result v4

    iput v4, v0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 458
    :cond_2a
    iget v4, v0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    if-ne v4, v3, :cond_3b

    .line 459
    invoke-static {v1}, Landroid/graphics/fonts/FontFileUtil;->unpackItalic(I)Z

    move-result v3

    iput v3, v0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    goto :goto_3b

    .line 462
    :cond_35
    const/16 v3, 0x190

    iput v3, v0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 463
    iput v2, v0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    .line 466
    .end local v1    # "packed":I
    :cond_3b
    :goto_3b
    iget v1, v0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 467
    const/16 v3, 0x3e8

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 466
    const/4 v3, 0x1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 468
    iget v1, v0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    if-ne v1, v3, :cond_50

    move v10, v3

    goto :goto_51

    :cond_50
    move v10, v2

    .line 469
    .local v10, "italic":Z
    :goto_51
    iget v1, v0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    if-ne v1, v3, :cond_56

    .line 470
    goto :goto_57

    :cond_56
    move v3, v2

    :goto_57
    move v1, v3

    .line 471
    .local v1, "slant":I
    invoke-static {}, Landroid/graphics/fonts/Font$Builder;->nInitBuilder()J

    move-result-wide v13

    .line 472
    .local v13, "builderPtr":J
    iget-object v3, v0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    if-eqz v3, :cond_75

    .line 473
    iget-object v3, v0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    array-length v4, v3

    :goto_63
    if-ge v2, v4, :cond_75

    aget-object v5, v3, v2

    .line 474
    .local v5, "axis":Landroid/graphics/fonts/FontVariationAxis;
    invoke-virtual {v5}, Landroid/graphics/fonts/FontVariationAxis;->getOpenTypeTagValue()I

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/fonts/FontVariationAxis;->getStyleValue()F

    move-result v7

    invoke-static {v13, v14, v6, v7}, Landroid/graphics/fonts/Font$Builder;->nAddAxis(JIF)V

    .line 473
    .end local v5    # "axis":Landroid/graphics/fonts/FontVariationAxis;
    add-int/lit8 v2, v2, 0x1

    goto :goto_63

    .line 477
    :cond_75
    iget-object v2, v0, Landroid/graphics/fonts/Font$Builder;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 478
    .local v2, "readonlyBuffer":Ljava/nio/ByteBuffer;
    iget-object v3, v0, Landroid/graphics/fonts/Font$Builder;->mFile:Ljava/io/File;

    if-nez v3, :cond_82

    const-string v3, ""

    goto :goto_88

    :cond_82
    iget-object v3, v0, Landroid/graphics/fonts/Font$Builder;->mFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    :goto_88
    move-object v7, v3

    .line 482
    .local v7, "filePath":Ljava/lang/String;
    iget-object v3, v0, Landroid/graphics/fonts/Font$Builder;->mFont:Landroid/graphics/fonts/Font;

    if-nez v3, :cond_a2

    .line 483
    iget-object v8, v0, Landroid/graphics/fonts/Font$Builder;->mLocaleList:Ljava/lang/String;

    iget v9, v0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    iget v11, v0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    move-wide v4, v13

    move-object v6, v2

    invoke-static/range {v4 .. v11}, Landroid/graphics/fonts/Font$Builder;->nBuild(JLjava/nio/ByteBuffer;Ljava/lang/String;Ljava/lang/String;IZI)J

    move-result-wide v3

    .line 485
    .local v3, "ptr":J
    new-instance v5, Landroid/graphics/fonts/Font;

    invoke-direct {v5, v3, v4}, Landroid/graphics/fonts/Font;-><init>(J)V

    move-wide v8, v3

    move-object v3, v5

    move-wide v4, v13

    .local v5, "font":Landroid/graphics/fonts/Font;
    goto :goto_ba

    .line 487
    .end local v3    # "ptr":J
    .end local v5    # "font":Landroid/graphics/fonts/Font;
    :cond_a2
    iget-object v3, v0, Landroid/graphics/fonts/Font$Builder;->mFont:Landroid/graphics/fonts/Font;

    invoke-virtual {v3}, Landroid/graphics/fonts/Font;->getNativePtr()J

    move-result-wide v11

    iget v15, v0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    iget v3, v0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    move-wide v4, v13

    .end local v13    # "builderPtr":J
    .local v4, "builderPtr":J
    move/from16 v16, v10

    move/from16 v17, v3

    invoke-static/range {v11 .. v17}, Landroid/graphics/fonts/Font$Builder;->nClone(JJIZI)J

    move-result-wide v8

    .line 488
    .local v8, "ptr":J
    new-instance v3, Landroid/graphics/fonts/Font;

    invoke-direct {v3, v8, v9}, Landroid/graphics/fonts/Font;-><init>(J)V

    .line 490
    .local v3, "font":Landroid/graphics/fonts/Font;
    :goto_ba
    return-object v3

    .line 450
    .end local v1    # "slant":I
    .end local v2    # "readonlyBuffer":Ljava/nio/ByteBuffer;
    .end local v3    # "font":Landroid/graphics/fonts/Font;
    .end local v4    # "builderPtr":J
    .end local v7    # "filePath":Ljava/lang/String;
    .end local v8    # "ptr":J
    .end local v10    # "italic":Z
    :cond_bb
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Failed to read font contents"

    iget-object v3, v0, Landroid/graphics/fonts/Font$Builder;->mException:Ljava/io/IOException;

    invoke-direct {v1, v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public whitelist setFontVariationSettings(Ljava/lang/String;)Landroid/graphics/fonts/Font$Builder;
    .registers 3
    .param p1, "variationSettings"    # Ljava/lang/String;

    .line 429
    invoke-static {p1}, Landroid/graphics/fonts/FontVariationAxis;->fromFontVariationSettings(Ljava/lang/String;)[Landroid/graphics/fonts/FontVariationAxis;

    move-result-object v0

    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    .line 430
    return-object p0
.end method

.method public whitelist setFontVariationSettings([Landroid/graphics/fonts/FontVariationAxis;)Landroid/graphics/fonts/Font$Builder;
    .registers 3
    .param p1, "axes"    # [Landroid/graphics/fonts/FontVariationAxis;

    .line 440
    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_a

    :cond_4
    invoke-virtual {p1}, [Landroid/graphics/fonts/FontVariationAxis;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/graphics/fonts/FontVariationAxis;

    :goto_a
    iput-object v0, p0, Landroid/graphics/fonts/Font$Builder;->mAxes:[Landroid/graphics/fonts/FontVariationAxis;

    .line 441
    return-object p0
.end method

.method public whitelist setSlant(I)Landroid/graphics/fonts/Font$Builder;
    .registers 3
    .param p1, "slant"    # I

    .line 404
    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_5

    :cond_4
    const/4 v0, 0x1

    :goto_5
    iput v0, p0, Landroid/graphics/fonts/Font$Builder;->mItalic:I

    .line 405
    return-object p0
.end method

.method public whitelist setTtcIndex(I)Landroid/graphics/fonts/Font$Builder;
    .registers 2
    .param p1, "ttcIndex"    # I

    .line 416
    iput p1, p0, Landroid/graphics/fonts/Font$Builder;->mTtcIndex:I

    .line 417
    return-object p0
.end method

.method public whitelist setWeight(I)Landroid/graphics/fonts/Font$Builder;
    .registers 4
    .param p1, "weight"    # I

    .line 386
    const/4 v0, 0x1

    if-gt v0, p1, :cond_8

    const/16 v1, 0x3e8

    if-gt p1, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 388
    iput p1, p0, Landroid/graphics/fonts/Font$Builder;->mWeight:I

    .line 389
    return-object p0
.end method
