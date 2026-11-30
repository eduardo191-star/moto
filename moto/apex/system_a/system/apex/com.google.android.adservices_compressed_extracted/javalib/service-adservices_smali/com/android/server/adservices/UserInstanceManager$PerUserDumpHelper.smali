.class final Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;
.super Ljava/lang/Object;
.source "UserInstanceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/adservices/UserInstanceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PerUserDumpHelper"
.end annotation


# instance fields
.field public appConsentMgr:Lcom/android/server/adservices/consent/AppConsentManager;

.field public blockedTopicsMgr:Lcom/android/server/adservices/BlockedTopicsManager;

.field public consentMgr:Lcom/android/server/adservices/consent/ConsentManager;

.field public rollbackHandlingMgr:Lcom/android/server/adservices/rollback/RollbackHandlingManager;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/adservices/UserInstanceManager-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;-><init>()V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;II)V
    .registers 6

    .line 223
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string v0, "%sUser #%d:\n"

    invoke-virtual {p1, v0, p3}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 224
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "  "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 225
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string p4, "%sid: %d\n"

    invoke-virtual {p1, p4, p3}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 226
    iget-object p3, p0, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;->consentMgr:Lcom/android/server/adservices/consent/ConsentManager;

    if-nez p3, :cond_39

    .line 227
    const-string p3, "%sno consent manager\n"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p1, p3, p4}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_3c

    .line 229
    :cond_39
    invoke-virtual {p3, p1, p2}, Lcom/android/server/adservices/consent/ConsentManager;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 231
    :goto_3c
    iget-object p3, p0, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;->appConsentMgr:Lcom/android/server/adservices/consent/AppConsentManager;

    if-nez p3, :cond_4a

    .line 232
    const-string p3, "%sno app consent manager\n"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p1, p3, p4}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_4d

    .line 234
    :cond_4a
    invoke-virtual {p3, p1, p2}, Lcom/android/server/adservices/consent/AppConsentManager;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 236
    :goto_4d
    iget-object p3, p0, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;->blockedTopicsMgr:Lcom/android/server/adservices/BlockedTopicsManager;

    if-nez p3, :cond_5b

    .line 237
    const-string p3, "%sno blocked topics manager\n"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p1, p3, p4}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_5e

    .line 239
    :cond_5b
    invoke-virtual {p3, p1, p2}, Lcom/android/server/adservices/BlockedTopicsManager;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 241
    :goto_5e
    iget-object p0, p0, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;->rollbackHandlingMgr:Lcom/android/server/adservices/rollback/RollbackHandlingManager;

    if-nez p0, :cond_6c

    .line 242
    const-string p0, "%sno rollback handling manager\n"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return-void

    .line 244
    :cond_6c
    invoke-virtual {p0, p1, p2}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void
.end method
