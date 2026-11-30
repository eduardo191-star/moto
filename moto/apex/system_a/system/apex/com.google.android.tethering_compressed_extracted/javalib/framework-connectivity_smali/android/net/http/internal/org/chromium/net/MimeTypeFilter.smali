.class public Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;
.super Ljava/lang/Object;
.source "MimeTypeFilter.java"

# interfaces
.implements Ljava/io/FileFilter;


# instance fields
.field private blacklist mAcceptAllMimeTypes:Z

.field private final blacklist mAcceptDirectory:Z

.field private final blacklist mExtensions:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mMimeSupertypes:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mMimeTypeMap:Landroid/webkit/MimeTypeMap;

.field private final blacklist mMimeTypes:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/List;Z)V
    .registers 8
    .param p2, "acceptDirectory"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 40
    .local p1, "mimeTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mExtensions:Ljava/util/HashSet;

    .line 29
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mMimeTypes:Ljava/util/HashSet;

    .line 30
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mMimeSupertypes:Ljava/util/HashSet;

    .line 41
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_77

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 42
    .local v1, "field":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 43
    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_45

    .line 44
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mExtensions:Ljava/util/HashSet;

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 45
    :cond_45
    const-string v2, "*/*"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 46
    iput-boolean v3, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mAcceptAllMimeTypes:Z

    goto :goto_76

    .line 47
    :cond_50
    const-string v2, "/*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_69

    .line 48
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mMimeSupertypes:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 49
    :cond_69
    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_76

    .line 50
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mMimeTypes:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 52
    .end local v1    # "field":Ljava/lang/String;
    :cond_76
    :goto_76
    goto :goto_1c

    .line 54
    :cond_77
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mMimeTypeMap:Landroid/webkit/MimeTypeMap;

    .line 55
    iput-boolean p2, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mAcceptDirectory:Z

    .line 56
    return-void
.end method

.method private static blacklist getMimeSupertype(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "mimeType"    # Ljava/lang/String;

    .line 95
    const-string v0, "/"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method private blacklist getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "ext"    # Ljava/lang/String;

    .line 90
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mMimeTypeMap:Landroid/webkit/MimeTypeMap;

    invoke-virtual {v0, p1}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 91
    .local v0, "mimeType":Ljava/lang/String;
    if-eqz v0, :cond_f

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    return-object v1
.end method


# virtual methods
.method public blacklist accept(Landroid/net/Uri;Ljava/lang/String;)Z
    .registers 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "mimeType"    # Ljava/lang/String;

    .line 60
    const/4 v0, 0x1

    if-eqz p1, :cond_21

    .line 61
    nop

    .line 62
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 63
    .local v1, "fileExtension":Ljava/lang/String;
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mExtensions:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 64
    return v0

    .line 66
    :cond_1b
    if-nez p2, :cond_21

    .line 67
    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 71
    .end local v1    # "fileExtension":Ljava/lang/String;
    :cond_21
    if-eqz p2, :cond_3c

    .line 72
    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mAcceptAllMimeTypes:Z

    if-nez v1, :cond_3b

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mMimeTypes:Ljava/util/HashSet;

    .line 73
    invoke-virtual {v1, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mMimeSupertypes:Ljava/util/HashSet;

    .line 74
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->getMimeSupertype(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 75
    :cond_3b
    return v0

    .line 78
    :cond_3c
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api accept(Ljava/io/File;)Z
    .registers 4
    .param p1, "file"    # Ljava/io/File;

    .line 83
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 84
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->mAcceptDirectory:Z

    return v0

    .line 86
    :cond_9
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/MimeTypeFilter;->accept(Landroid/net/Uri;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
