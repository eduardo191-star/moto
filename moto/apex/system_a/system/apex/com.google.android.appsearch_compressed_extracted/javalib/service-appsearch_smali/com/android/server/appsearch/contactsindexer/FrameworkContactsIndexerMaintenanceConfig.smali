.class public final Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerMaintenanceConfig;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;


# static fields
.field public static final INSTANCE:Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerMaintenanceConfig;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerMaintenanceConfig;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerMaintenanceConfig;->INSTANCE:Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerMaintenanceConfig;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final getLocalService()Ljava/lang/Class;
    .registers 1

    .line 1
    const-class p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getMinJobId()I
    .registers 1

    .line 1
    const p0, 0x10286ef

    .line 2
    .line 3
    .line 4
    return p0
.end method
