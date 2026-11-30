.class public final Lcom/android/server/healthconnect/migration/DataMigrationManager$EntityWriteException;
.super Ljava/lang/Exception;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field private final mEntityId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 1
    const-string v0, "Error writing entity: "

    .line 2
    .line 3
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-direct {p0, v0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager$EntityWriteException;->mEntityId:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final getEntityId()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager$EntityWriteException;->mEntityId:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
