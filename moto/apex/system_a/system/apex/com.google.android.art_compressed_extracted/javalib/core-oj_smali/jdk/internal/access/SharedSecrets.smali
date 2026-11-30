.class public Ljdk/internal/access/SharedSecrets;
.super Ljava/lang/Object;
.source "SharedSecrets.java"


# static fields
.field private static blacklist javaIOFileDescriptorAccess:Ljdk/internal/access/JavaIOFileDescriptorAccess;

.field private static final blacklist javaLangAccess:Ljava/lang/JavaLangAccess;

.field private static blacklist javaNioAccess:Ljdk/internal/access/JavaNioAccess;

.field private static blacklist javaObjectInputStreamAccess:Ljdk/internal/access/JavaObjectInputStreamAccess;

.field private static blacklist javaUtilCollectionAccess:Ljdk/internal/access/JavaUtilCollectionAccess;

.field private static final blacklist unsafe:Ljdk/internal/misc/Unsafe;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 52
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Ljdk/internal/access/SharedSecrets;->unsafe:Ljdk/internal/misc/Unsafe;

    .line 60
    new-instance v0, Ljava/lang/JavaLangAccess;

    invoke-direct {v0}, Ljava/lang/JavaLangAccess;-><init>()V

    sput-object v0, Ljdk/internal/access/SharedSecrets;->javaLangAccess:Ljava/lang/JavaLangAccess;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist ensureClassInitialized(Ljava/lang/Class;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 445
    .local p0, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Ljdk/internal/access/SharedSecrets;->unsafe:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v0, p0}, Ljdk/internal/misc/Unsafe;->ensureClassInitialized(Ljava/lang/Class;)V

    .line 446
    return-void
.end method

.method public static blacklist getJavaIOFileDescriptorAccess()Ljdk/internal/access/JavaIOFileDescriptorAccess;
    .registers 2

    .line 270
    sget-object v0, Ljdk/internal/access/SharedSecrets;->javaIOFileDescriptorAccess:Ljdk/internal/access/JavaIOFileDescriptorAccess;

    .line 271
    .local v0, "access":Ljdk/internal/access/JavaIOFileDescriptorAccess;
    if-nez v0, :cond_b

    .line 272
    const-class v1, Ljava/io/FileDescriptor;

    invoke-static {v1}, Ljdk/internal/access/SharedSecrets;->ensureClassInitialized(Ljava/lang/Class;)V

    .line 273
    sget-object v0, Ljdk/internal/access/SharedSecrets;->javaIOFileDescriptorAccess:Ljdk/internal/access/JavaIOFileDescriptorAccess;

    .line 275
    :cond_b
    return-object v0
.end method

.method public static blacklist getJavaLangAccess()Ljava/lang/JavaLangAccess;
    .registers 1

    .line 137
    sget-object v0, Ljdk/internal/access/SharedSecrets;->javaLangAccess:Ljava/lang/JavaLangAccess;

    return-object v0
.end method

.method public static blacklist getJavaNioAccess()Ljdk/internal/access/JavaNioAccess;
    .registers 2

    .line 227
    sget-object v0, Ljdk/internal/access/SharedSecrets;->javaNioAccess:Ljdk/internal/access/JavaNioAccess;

    .line 228
    .local v0, "access":Ljdk/internal/access/JavaNioAccess;
    if-nez v0, :cond_b

    .line 231
    const-class v1, Ljava/nio/Buffer;

    invoke-static {v1}, Ljdk/internal/access/SharedSecrets;->ensureClassInitialized(Ljava/lang/Class;)V

    .line 232
    sget-object v0, Ljdk/internal/access/SharedSecrets;->javaNioAccess:Ljdk/internal/access/JavaNioAccess;

    .line 234
    :cond_b
    return-object v0
.end method

.method public static blacklist getJavaObjectInputStreamAccess()Ljdk/internal/access/JavaObjectInputStreamAccess;
    .registers 2

    .line 362
    sget-object v0, Ljdk/internal/access/SharedSecrets;->javaObjectInputStreamAccess:Ljdk/internal/access/JavaObjectInputStreamAccess;

    .line 363
    .local v0, "access":Ljdk/internal/access/JavaObjectInputStreamAccess;
    if-nez v0, :cond_b

    .line 364
    const-class v1, Ljava/io/ObjectInputStream;

    invoke-static {v1}, Ljdk/internal/access/SharedSecrets;->ensureClassInitialized(Ljava/lang/Class;)V

    .line 365
    sget-object v0, Ljdk/internal/access/SharedSecrets;->javaObjectInputStreamAccess:Ljdk/internal/access/JavaObjectInputStreamAccess;

    .line 367
    :cond_b
    return-object v0
.end method

.method public static blacklist getJavaUtilCollectionAccess()Ljdk/internal/access/JavaUtilCollectionAccess;
    .registers 4

    .line 107
    sget-object v0, Ljdk/internal/access/SharedSecrets;->javaUtilCollectionAccess:Ljdk/internal/access/JavaUtilCollectionAccess;

    .line 108
    .local v0, "access":Ljdk/internal/access/JavaUtilCollectionAccess;
    if-nez v0, :cond_11

    .line 110
    :try_start_4
    const-string v1, "java.util.ImmutableCollections$Access"

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    .line 111
    sget-object v1, Ljdk/internal/access/SharedSecrets;->javaUtilCollectionAccess:Ljdk/internal/access/JavaUtilCollectionAccess;
    :try_end_d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_d} :catch_f

    move-object v0, v1

    .line 112
    :goto_e
    goto :goto_11

    :catch_f
    move-exception v1

    goto :goto_e

    .line 114
    :cond_11
    :goto_11
    return-object v0
.end method

.method public static blacklist setJavaIOFileDescriptorAccess(Ljdk/internal/access/JavaIOFileDescriptorAccess;)V
    .registers 1
    .param p0, "jiofda"    # Ljdk/internal/access/JavaIOFileDescriptorAccess;

    .line 252
    sput-object p0, Ljdk/internal/access/SharedSecrets;->javaIOFileDescriptorAccess:Ljdk/internal/access/JavaIOFileDescriptorAccess;

    .line 253
    return-void
.end method

.method public static blacklist setJavaNioAccess(Ljdk/internal/access/JavaNioAccess;)V
    .registers 1
    .param p0, "jna"    # Ljdk/internal/access/JavaNioAccess;

    .line 224
    sput-object p0, Ljdk/internal/access/SharedSecrets;->javaNioAccess:Ljdk/internal/access/JavaNioAccess;

    .line 225
    return-void
.end method

.method public static blacklist setJavaObjectInputStreamAccess(Ljdk/internal/access/JavaObjectInputStreamAccess;)V
    .registers 1
    .param p0, "access"    # Ljdk/internal/access/JavaObjectInputStreamAccess;

    .line 370
    sput-object p0, Ljdk/internal/access/SharedSecrets;->javaObjectInputStreamAccess:Ljdk/internal/access/JavaObjectInputStreamAccess;

    .line 371
    return-void
.end method

.method public static blacklist setJavaUtilCollectionAccess(Ljdk/internal/access/JavaUtilCollectionAccess;)V
    .registers 1
    .param p0, "juca"    # Ljdk/internal/access/JavaUtilCollectionAccess;

    .line 104
    sput-object p0, Ljdk/internal/access/SharedSecrets;->javaUtilCollectionAccess:Ljdk/internal/access/JavaUtilCollectionAccess;

    .line 105
    return-void
.end method
