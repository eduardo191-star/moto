.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;
.super Ljava/lang/Object;
.source "SecureMotorolaSettingsAdapter.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 15
    const-class v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->mContext:Landroid/content/Context;

    .line 21
    return-void
.end method


# virtual methods
.method public getUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3
    .param p1, "property"    # Ljava/lang/String;

    .line 24
    invoke-static {p1}, Lcom/motorola/android/provider/MotorolaSettings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public putInt(Ljava/lang/String;I)V
    .registers 6
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "value"    # I

    .line 39
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/motorola/android/provider/MotorolaSettings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    .line 43
    goto :goto_26

    .line 40
    :catch_a
    move-exception v0

    .line 41
    .local v0, "ex":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SecureMotorolaSettingsImpl error setting "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " property."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 42
    .local v1, "message":Ljava/lang/String;
    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 44
    .end local v0    # "ex":Ljava/lang/Exception;
    .end local v1    # "message":Ljava/lang/String;
    :goto_26
    return-void
.end method

.method public putIntForUser(Ljava/lang/String;II)V
    .registers 7
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "value"    # I
    .param p3, "userId"    # I

    .line 29
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->mContext:Landroid/content/Context;

    .line 30
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 29
    invoke-static {v0, p1, p2, p3}, Lcom/motorola/android/provider/MotorolaSettings$Secure;->putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    .line 34
    goto :goto_26

    .line 31
    :catch_a
    move-exception v0

    .line 32
    .local v0, "ex":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SecureMotorolaSettingsImpl error setting "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " property."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 33
    .local v1, "message":Ljava/lang/String;
    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 35
    .end local v0    # "ex":Ljava/lang/Exception;
    .end local v1    # "message":Ljava/lang/String;
    :goto_26
    return-void
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 48
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/motorola/android/provider/MotorolaSettings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    .line 52
    goto :goto_26

    .line 49
    :catch_a
    move-exception v0

    .line 50
    .local v0, "ex":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SecureMotorolaSettingsImpl error setting "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " property."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 51
    .local v1, "message":Ljava/lang/String;
    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/SecureMotorolaSettingsAdapter;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    .end local v0    # "ex":Ljava/lang/Exception;
    .end local v1    # "message":Ljava/lang/String;
    :goto_26
    return-void
.end method
