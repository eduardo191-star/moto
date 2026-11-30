.class public Lcom/motorola/server/enterprise/MotoDpmsProvider;
.super Landroid/content/ContentProvider;
.source "MotoDpmsProvider.java"


# annotations
.annotation build Lcom/android/internal/annotations/Keep;
.end annotation


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.motorola.server.enterprise.provider"

.field public static final BASE_URI_PATH:Ljava/lang/String; = "content://com.motorola.server.enterprise.provider/"

.field public static final CUSTOM_LOGO_POLICY_KEY:Ljava/lang/String; = "customlogo"

.field public static final CUSTOM_LOGO_POLICY_URI_KEY:Ljava/lang/String; = "content://com.motorola.server.enterprise.provider/customlogo?"

.field public static final CUSTOM_MEDIA_DIR:Ljava/lang/String; = "/data/system/media/"

.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    const-class v0, Lcom/motorola/server/enterprise/MotoDpmsProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/MotoDpmsProvider;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 9
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "arg"    # Ljava/lang/String;
    .param p3, "extras"    # Landroid/os/Bundle;

    .line 88
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 90
    .local v0, "mdpms":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    const/4 v1, 0x0

    if-nez v0, :cond_17

    .line 91
    sget-object v2, Lcom/motorola/server/enterprise/MotoDpmsProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "MotoDevicePolicyManager is null"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    return-object v1

    .line 95
    :cond_17
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_7c

    :cond_1e
    goto :goto_47

    :sswitch_1f
    const-string v2, "method_outgoing_call"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x1

    goto :goto_48

    :sswitch_29
    const-string v2, "method_outgoing_sms"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x3

    goto :goto_48

    :sswitch_33
    const-string v2, "method_incoming_call"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x0

    goto :goto_48

    :sswitch_3d
    const-string v2, "method_incoming_sms"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x2

    goto :goto_48

    :goto_47
    const/4 v2, -0x1

    :goto_48
    packed-switch v2, :pswitch_data_8e

    .line 116
    sget-object v2, Lcom/motorola/server/enterprise/MotoDpmsProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Method not recognized"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    return-object v1

    .line 100
    :pswitch_53
    const-string v2, "field_number_to_check"

    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 102
    .local v2, "numbersToCheck":[Ljava/lang/String;
    if-eqz v2, :cond_5e

    array-length v3, v2

    if-nez v3, :cond_5f

    :cond_5e
    goto :goto_73

    .line 107
    :cond_5f
    nop

    .line 108
    invoke-static {p1}, Lcom/motorola/internal/enterprise/callandmessage/PolicyTypeHelper;->getPolicyType(Ljava/lang/String;)I

    move-result v1

    .line 107
    invoke-virtual {v0, v2, v1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->isUnderCallAndMessagePolicy([Ljava/lang/String;I)[Z

    move-result-object v1

    .line 110
    .local v1, "result":[Z
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 111
    .local v3, "ret":Landroid/os/Bundle;
    const-string v4, "field_feature_is_enabled"

    invoke-virtual {v3, v4, v1}, Landroid/os/Bundle;->putBooleanArray(Ljava/lang/String;[Z)V

    .line 113
    return-object v3

    .line 103
    .end local v1    # "result":[Z
    .end local v3    # "ret":Landroid/os/Bundle;
    :goto_73
    sget-object v3, Lcom/motorola/server/enterprise/MotoDpmsProvider;->LOG_TAG:Ljava/lang/String;

    const-string v4, "The numbers to check was null or empty"

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    return-object v1

    nop

    :sswitch_data_7c
    .sparse-switch
        -0x6a35cfa2 -> :sswitch_3d
        0x237467f9 -> :sswitch_33
        0x3cb458a4 -> :sswitch_29
        0x59cf4873 -> :sswitch_1f
    .end sparse-switch

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_53
        :pswitch_53
        :pswitch_53
        :pswitch_53
    .end packed-switch
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "s"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "strings"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 64
    const/4 v0, 0x0

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 3
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 53
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 4
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "contentValues"    # Landroid/content/ContentValues;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 59
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .registers 2

    .line 41
    const/4 v0, 0x0

    return v0
.end method

.method public openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 8
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "mode"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 74
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 75
    .local v0, "key":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    packed-switch v1, :pswitch_data_3e

    :cond_b
    goto :goto_16

    :pswitch_c
    const-string v1, "customlogo"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v1, 0x0

    goto :goto_17

    :goto_16
    const/4 v1, -0x1

    :goto_17
    packed-switch v1, :pswitch_data_44

    .line 82
    const/4 v1, 0x0

    return-object v1

    .line 77
    :pswitch_1c
    invoke-virtual {p1}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v1

    .line 78
    .local v1, "filename":Ljava/lang/String;
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/data/system/media/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 79
    .local v2, "file":Ljava/io/File;
    const/high16 v3, 0x10000000

    invoke-static {v2, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    return-object v3

    nop

    :pswitch_data_3e
    .packed-switch -0x5e3bcf64
        :pswitch_c
    .end packed-switch

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_1c
    .end packed-switch
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 7
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "strings"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "s"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "strings1"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "s1"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 47
    const/4 v0, 0x0

    return-object v0
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 6
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "contentValues"    # Landroid/content/ContentValues;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "s"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "strings"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 69
    const/4 v0, 0x0

    return v0
.end method
