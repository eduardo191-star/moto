.class Lcom/android/server/display/DeviceStateToLayoutMap;
.super Ljava/lang/Object;
.source "DeviceStateToLayoutMap.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final CONFIG_FILE_PATH:Ljava/lang/String; = "etc/displayconfig/display_layout_configuration.xml"

.field private static final DATA_CONFIG_FILE_PATH:Ljava/lang/String; = "system/displayconfig/display_layout_configuration.xml"

.field private static final FRONT_STRING:Ljava/lang/String; = "front"

.field private static final POSITION_FRONT:I = 0x0

.field private static final POSITION_REAR:I = 0x1

.field private static final POSITION_UNKNOWN:I = -0x1

.field private static final REAR_STRING:Ljava/lang/String; = "rear"

.field public static final STATE_DEFAULT:I = -0x1

.field private static final TAG:Ljava/lang/String; = "DeviceStateToLayoutMap"


# instance fields
.field private final mIdProducer:Lcom/android/server/display/layout/DisplayIdProducer;

.field private final mIsPortInDisplayLayoutEnabled:Z

.field private final mLayoutMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/display/layout/Layout;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 51
    return-void
.end method

.method constructor <init>(Lcom/android/server/display/layout/DisplayIdProducer;Lcom/android/server/display/feature/DisplayManagerFlags;)V
    .registers 4
    .param p1, "idProducer"    # Lcom/android/server/display/layout/DisplayIdProducer;
    .param p2, "flags"    # Lcom/android/server/display/feature/DisplayManagerFlags;

    .line 75
    invoke-static {}, Lcom/android/server/display/DeviceStateToLayoutMap;->getConfigFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/display/DeviceStateToLayoutMap;-><init>(Lcom/android/server/display/layout/DisplayIdProducer;Lcom/android/server/display/feature/DisplayManagerFlags;Ljava/io/File;)V

    .line 76
    return-void
.end method

.method constructor <init>(Lcom/android/server/display/layout/DisplayIdProducer;Lcom/android/server/display/feature/DisplayManagerFlags;Ljava/io/File;)V
    .registers 5
    .param p1, "idProducer"    # Lcom/android/server/display/layout/DisplayIdProducer;
    .param p2, "flags"    # Lcom/android/server/display/feature/DisplayManagerFlags;
    .param p3, "configFile"    # Ljava/io/File;

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mLayoutMap:Landroid/util/SparseArray;

    .line 80
    invoke-virtual {p2}, Lcom/android/server/display/feature/DisplayManagerFlags;->isPortInDisplayLayoutEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mIsPortInDisplayLayoutEnabled:Z

    .line 81
    iput-object p1, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mIdProducer:Lcom/android/server/display/layout/DisplayIdProducer;

    .line 82
    invoke-virtual {p0, p3}, Lcom/android/server/display/DeviceStateToLayoutMap;->loadLayoutsFromConfig(Ljava/io/File;)V

    .line 83
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/android/server/display/DeviceStateToLayoutMap;->createLayout(I)Lcom/android/server/display/layout/Layout;

    .line 84
    return-void
.end method

.method private createLayout(I)Lcom/android/server/display/layout/Layout;
    .registers 4
    .param p1, "state"    # I

    .line 193
    iget-object v0, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mLayoutMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Attempted to create a second layout for state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeviceStateToLayoutMap"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    const/4 v0, 0x0

    return-object v0

    .line 198
    :cond_20
    new-instance v0, Lcom/android/server/display/layout/Layout;

    invoke-direct {v0}, Lcom/android/server/display/layout/Layout;-><init>()V

    .line 199
    .local v0, "layout":Lcom/android/server/display/layout/Layout;
    iget-object v1, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mLayoutMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 200
    return-object v0
.end method

.method private static getConfigFile()Ljava/io/File;
    .registers 3

    .line 87
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    const-string/jumbo v1, "system/displayconfig/display_layout_configuration.xml"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/Environment;->buildPath(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 89
    .local v0, "configFileFromDataDir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 90
    return-object v0

    .line 92
    :cond_16
    invoke-static {}, Landroid/os/Environment;->getVendorDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "etc/displayconfig/display_layout_configuration.xml"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/os/Environment;->buildPath(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    return-object v1
.end method

.method private getDisplayAddressForLayoutDisplay(Lcom/android/server/display/config/layout/Display;)Landroid/view/DisplayAddress;
    .registers 6
    .param p1, "display"    # Lcom/android/server/display/config/layout/Display;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 170
    invoke-virtual {p1}, Lcom/android/server/display/config/layout/Display;->getAddress_optional()Ljava/math/BigInteger;

    move-result-object v0

    .line 171
    .local v0, "xmlAddress":Ljava/math/BigInteger;
    if-eqz v0, :cond_f

    .line 172
    invoke-virtual {v0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/view/DisplayAddress;->fromPhysicalDisplayId(J)Landroid/view/DisplayAddress$Physical;

    move-result-object v1

    return-object v1

    .line 174
    :cond_f
    iget-boolean v1, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mIsPortInDisplayLayoutEnabled:Z

    if-eqz v1, :cond_28

    invoke-virtual {p1}, Lcom/android/server/display/config/layout/Display;->getPort_optional()Ljava/math/BigInteger;

    move-result-object v1

    if-eqz v1, :cond_28

    .line 178
    invoke-virtual {p1}, Lcom/android/server/display/config/layout/Display;->getPort_optional()Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v1

    long-to-int v1, v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/view/DisplayAddress;->fromPortAndModel(ILjava/lang/Long;)Landroid/view/DisplayAddress$Physical;

    move-result-object v1

    return-object v1

    .line 175
    :cond_28
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Must specify a display identifier in display layout configuration: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private getPosition(Ljava/lang/String;)I
    .registers 4
    .param p1, "position"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 183
    const/4 v0, -0x1

    .line 184
    .local v0, "positionInt":I
    const-string/jumbo v1, "front"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 185
    const/4 v0, 0x0

    goto :goto_16

    .line 186
    :cond_c
    const-string/jumbo v1, "rear"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 187
    const/4 v0, 0x1

    .line 189
    :cond_16
    :goto_16
    return v0
.end method


# virtual methods
.method public dumpLocked(Landroid/util/IndentingPrintWriter;)V
    .registers 5
    .param p1, "ipw"    # Landroid/util/IndentingPrintWriter;

    .line 97
    const-string v0, "DeviceStateToLayoutMap:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 98
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mIsPortInDisplayLayoutEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mIsPortInDisplayLayoutEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 101
    const-string v0, "Registered Layouts:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 102
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_25
    iget-object v1, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mLayoutMap:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_59

    .line 103
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "state("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mLayoutMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mLayoutMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 102
    add-int/lit8 v0, v0, 0x1

    goto :goto_25

    :cond_59
    nop

    .line 105
    .end local v0    # "i":I
    return-void
.end method

.method get(I)Lcom/android/server/display/layout/Layout;
    .registers 5
    .param p1, "state"    # I

    .line 108
    iget-object v0, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mLayoutMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/display/layout/Layout;

    .line 109
    .local v0, "layout":Lcom/android/server/display/layout/Layout;
    if-nez v0, :cond_14

    .line 110
    iget-object v1, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mLayoutMap:Landroid/util/SparseArray;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/android/server/display/layout/Layout;

    .line 112
    :cond_14
    return-object v0
.end method

.method loadLayoutsFromConfig(Ljava/io/File;)V
    .registers 26
    .param p1, "configFile"    # Ljava/io/File;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 124
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_b

    .line 125
    return-void

    .line 128
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Loading display layouts from "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "DeviceStateToLayoutMap"

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    :try_start_21
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_2b} :catch_4a
    .catch Ljavax/xml/datatype/DatatypeConfigurationException; {:try_start_21 .. :try_end_2b} :catch_4a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_21 .. :try_end_2b} :catch_4a

    move-object v4, v0

    .line 130
    .local v4, "in":Ljava/io/InputStream;
    :try_start_2c
    invoke-static {v4}, Lcom/android/server/display/config/layout/XmlParser;->read(Ljava/io/InputStream;)Lcom/android/server/display/config/layout/Layouts;

    move-result-object v0

    .line 131
    .local v0, "layouts":Lcom/android/server/display/config/layout/Layouts;
    if-nez v0, :cond_51

    .line 132
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Display layout config not found: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catchall {:try_start_2c .. :try_end_46} :catchall_4d

    .line 162
    :try_start_46
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_49} :catch_4a
    .catch Ljavax/xml/datatype/DatatypeConfigurationException; {:try_start_46 .. :try_end_49} :catch_4a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_46 .. :try_end_49} :catch_4a

    .line 133
    return-void

    .line 162
    .end local v0    # "layouts":Lcom/android/server/display/config/layout/Layouts;
    .end local v4    # "in":Ljava/io/InputStream;
    :catch_4a
    move-exception v0

    goto/16 :goto_ec

    .line 129
    .restart local v4    # "in":Ljava/io/InputStream;
    :catchall_4d
    move-exception v0

    move-object v5, v0

    goto/16 :goto_e2

    .line 135
    .restart local v0    # "layouts":Lcom/android/server/display/config/layout/Layouts;
    :cond_51
    :try_start_51
    invoke-virtual {v0}, Lcom/android/server/display/config/layout/Layouts;->getLayout()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_59
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_dc

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/display/config/layout/Layout;

    .line 136
    .local v6, "l":Lcom/android/server/display/config/layout/Layout;
    invoke-virtual {v6}, Lcom/android/server/display/config/layout/Layout;->getState()Ljava/math/BigInteger;

    move-result-object v7

    invoke-virtual {v7}, Ljava/math/BigInteger;->intValue()I

    move-result v7

    .line 137
    .local v7, "state":I
    invoke-direct {v1, v7}, Lcom/android/server/display/DeviceStateToLayoutMap;->createLayout(I)Lcom/android/server/display/layout/Layout;

    move-result-object v8

    .line 138
    .local v8, "layout":Lcom/android/server/display/layout/Layout;
    invoke-virtual {v6}, Lcom/android/server/display/config/layout/Layout;->getDisplay()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_79
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d3

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/display/config/layout/Display;

    move-object v13, v9

    .line 139
    .local v13, "d":Lcom/android/server/display/config/layout/Display;
    nop

    .line 140
    invoke-direct {v1, v13}, Lcom/android/server/display/DeviceStateToLayoutMap;->getDisplayAddressForLayoutDisplay(Lcom/android/server/display/config/layout/Display;)Landroid/view/DisplayAddress;

    move-result-object v9

    .line 142
    .local v9, "address":Landroid/view/DisplayAddress;
    invoke-virtual {v13}, Lcom/android/server/display/config/layout/Display;->getPosition()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Lcom/android/server/display/DeviceStateToLayoutMap;->getPosition(Ljava/lang/String;)I

    move-result v14

    .line 143
    .local v14, "position":I
    invoke-virtual {v13}, Lcom/android/server/display/config/layout/Display;->getLeadDisplayAddress()Ljava/math/BigInteger;

    move-result-object v10

    move-object/from16 v21, v10

    .line 144
    .local v21, "leadDisplayPhysicalId":Ljava/math/BigInteger;
    if-nez v21, :cond_9e

    const/4 v10, 0x0

    move-object v15, v10

    goto :goto_a8

    .line 145
    :cond_9e
    nop

    .line 146
    invoke-virtual/range {v21 .. v21}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v10

    .line 145
    invoke-static {v10, v11}, Landroid/view/DisplayAddress;->fromPhysicalDisplayId(J)Landroid/view/DisplayAddress$Physical;

    move-result-object v10

    move-object v15, v10

    :goto_a8
    nop

    .line 147
    .local v15, "leadDisplayAddress":Landroid/view/DisplayAddress;
    nop

    .line 149
    invoke-virtual {v13}, Lcom/android/server/display/config/layout/Display;->isDefaultDisplay()Z

    move-result v10

    .line 150
    invoke-virtual {v13}, Lcom/android/server/display/config/layout/Display;->isEnabled()Z

    move-result v11

    .line 151
    invoke-virtual {v13}, Lcom/android/server/display/config/layout/Display;->getDisplayGroup()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v22, v0

    .end local v0    # "layouts":Lcom/android/server/display/config/layout/Layouts;
    .local v22, "layouts":Lcom/android/server/display/config/layout/Layouts;
    iget-object v0, v1, Lcom/android/server/display/DeviceStateToLayoutMap;->mIdProducer:Lcom/android/server/display/layout/DisplayIdProducer;

    .line 155
    invoke-virtual {v13}, Lcom/android/server/display/config/layout/Display;->getBrightnessThrottlingMapId()Ljava/lang/String;

    move-result-object v16

    .line 156
    invoke-virtual {v13}, Lcom/android/server/display/config/layout/Display;->getRefreshRateZoneId()Ljava/lang/String;

    move-result-object v17

    .line 157
    invoke-virtual {v13}, Lcom/android/server/display/config/layout/Display;->getRefreshRateThermalThrottlingMapId()Ljava/lang/String;

    move-result-object v18

    .line 158
    invoke-virtual {v13}, Lcom/android/server/display/config/layout/Display;->getPowerThrottlingMapId()Ljava/lang/String;

    move-result-object v19

    .line 147
    move-object/from16 v23, v13

    .end local v13    # "d":Lcom/android/server/display/config/layout/Display;
    .local v23, "d":Lcom/android/server/display/config/layout/Display;
    move-object v13, v0

    invoke-virtual/range {v8 .. v19}, Lcom/android/server/display/layout/Layout;->createDisplayLocked(Landroid/view/DisplayAddress;ZZLjava/lang/String;Lcom/android/server/display/layout/DisplayIdProducer;ILandroid/view/DisplayAddress;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    .end local v9    # "address":Landroid/view/DisplayAddress;
    .end local v14    # "position":I
    .end local v15    # "leadDisplayAddress":Landroid/view/DisplayAddress;
    .end local v21    # "leadDisplayPhysicalId":Ljava/math/BigInteger;
    .end local v23    # "d":Lcom/android/server/display/config/layout/Display;
    move-object/from16 v0, v22

    goto :goto_79

    .line 160
    .end local v22    # "layouts":Lcom/android/server/display/config/layout/Layouts;
    .restart local v0    # "layouts":Lcom/android/server/display/config/layout/Layouts;
    :cond_d3
    move-object/from16 v22, v0

    .end local v0    # "layouts":Lcom/android/server/display/config/layout/Layouts;
    .restart local v22    # "layouts":Lcom/android/server/display/config/layout/Layouts;
    invoke-virtual {v8}, Lcom/android/server/display/layout/Layout;->postProcessLocked()V
    :try_end_d8
    .catchall {:try_start_51 .. :try_end_d8} :catchall_4d

    .line 161
    .end local v6    # "l":Lcom/android/server/display/config/layout/Layout;
    .end local v7    # "state":I
    .end local v8    # "layout":Lcom/android/server/display/layout/Layout;
    move-object/from16 v0, v22

    goto/16 :goto_59

    .line 135
    .end local v22    # "layouts":Lcom/android/server/display/config/layout/Layouts;
    .restart local v0    # "layouts":Lcom/android/server/display/config/layout/Layouts;
    :cond_dc
    move-object/from16 v22, v0

    .line 162
    .end local v0    # "layouts":Lcom/android/server/display/config/layout/Layouts;
    :try_start_de
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_e1
    .catch Ljava/io/IOException; {:try_start_de .. :try_end_e1} :catch_4a
    .catch Ljavax/xml/datatype/DatatypeConfigurationException; {:try_start_de .. :try_end_e1} :catch_4a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_de .. :try_end_e1} :catch_4a

    .line 165
    .end local v4    # "in":Ljava/io/InputStream;
    goto :goto_101

    .line 129
    .restart local v4    # "in":Ljava/io/InputStream;
    :goto_e2
    :try_start_e2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_e5
    .catchall {:try_start_e2 .. :try_end_e5} :catchall_e6

    goto :goto_eb

    :catchall_e6
    move-exception v0

    move-object v6, v0

    :try_start_e8
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/android/server/display/DeviceStateToLayoutMap;
    .end local p1    # "configFile":Ljava/io/File;
    :goto_eb
    throw v5
    :try_end_ec
    .catch Ljava/io/IOException; {:try_start_e8 .. :try_end_ec} :catch_4a
    .catch Ljavax/xml/datatype/DatatypeConfigurationException; {:try_start_e8 .. :try_end_ec} :catch_4a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_e8 .. :try_end_ec} :catch_4a

    .line 162
    .end local v4    # "in":Ljava/io/InputStream;
    .restart local p0    # "this":Lcom/android/server/display/DeviceStateToLayoutMap;
    .restart local p1    # "configFile":Ljava/io/File;
    :goto_ec
    nop

    .line 163
    .local v0, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Encountered an error while reading/parsing display layout config file: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 166
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_101
    return-void
.end method

.method size()I
    .registers 2

    .line 116
    iget-object v0, p0, Lcom/android/server/display/DeviceStateToLayoutMap;->mLayoutMap:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    return v0
.end method
