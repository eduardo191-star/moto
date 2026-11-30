.class public Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHalAidlBase.java"

# interfaces
.implements Ljava/util/function/IntConsumer;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;


# direct methods
.method protected constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;)V
    .registers 2

    .line 215
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(I)V
    .registers 6

    .line 218
    const-string v0, "Keystore migration returned with success="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-object v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x1

    if-eq p1, v2, :cond_15

    if-nez p1, :cond_d

    goto :goto_15

    .line 224
    :cond_d
    :try_start_d
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mHasMigratedLegacyKeystoreAliases:Z

    goto :goto_19

    :catchall_13
    move-exception p0

    goto :goto_3d

    .line 222
    :cond_15
    :goto_15
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iput-boolean v2, v3, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mHasMigratedLegacyKeystoreAliases:Z

    .line 226
    :goto_19
    const-string v2, "SupplicantStaIfaceHalAidlBase"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-boolean v0, v0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mHasMigratedLegacyKeystoreAliases:Z

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", statusCode="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mKeystoreMigrationStatusConsumer:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;

    .line 230
    monitor-exit v1

    return-void

    :goto_3d
    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_d .. :try_end_3e} :catchall_13

    throw p0
.end method
