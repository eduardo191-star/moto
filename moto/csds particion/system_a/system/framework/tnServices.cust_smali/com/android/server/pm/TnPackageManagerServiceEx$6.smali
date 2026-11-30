.class Lcom/android/server/pm/TnPackageManagerServiceEx$6;
.super Ljava/lang/Object;
.source "TnPackageManagerServiceEx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/pm/TnPackageManagerServiceEx;->tryGetMccMncScan()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;


# direct methods
.method public static synthetic $r8$lambda$jLQAhORhXDEOp1REUi-oK4kpRSo(Lcom/android/server/pm/TnPackageManagerServiceEx$6;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx$6;->lambda$run$0(Ljava/util/Set;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wPvLSLh82IjM0gBtuA_RkfA2AjM(Lcom/android/server/pm/TnPackageManagerServiceEx$6;Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx$6;->lambda$run$1(Ljava/util/Set;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/pm/TnPackageManagerServiceEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1085
    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$6;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$run$0(Ljava/util/Set;)V
    .registers 3
    .param p1, "scanFilePaths"    # Ljava/util/Set;

    .line 1193
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$6;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$mforceInstallApps(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V

    return-void
.end method

.method private synthetic lambda$run$1(Ljava/util/Set;)V
    .registers 3
    .param p1, "disabledPackages"    # Ljava/util/Set;

    .line 1204
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$6;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v0, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$mforceDisablePackages(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 22

    .line 1088
    move-object/from16 v0, p0

    const-string v1, "gsm.sim.operator.numeric"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1090
    .local v1, "prop":Ljava/lang/String;
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1091
    .local v2, "codes":[Ljava/lang/String;
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1093
    .local v3, "scanFilePaths":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .line 1094
    .local v4, "mccmnc":Ljava/lang/String;
    array-length v5, v2

    const/4 v6, 0x0

    move v7, v6

    :goto_19
    if-ge v7, v5, :cond_29

    aget-object v8, v2, v7

    .line 1095
    .local v8, "code":Ljava/lang/String;
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_27

    .line 1096
    nop

    .line 1094
    .end local v8    # "code":Ljava/lang/String;
    add-int/lit8 v7, v7, 0x1

    goto :goto_19

    .line 1099
    .restart local v8    # "code":Ljava/lang/String;
    :cond_27
    move-object v4, v8

    .line 1100
    nop

    .line 1105
    .end local v8    # "code":Ljava/lang/String;
    :cond_29
    if-nez v4, :cond_37

    .line 1106
    iget-object v5, v0, Lcom/android/server/pm/TnPackageManagerServiceEx$6;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v5}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmHandler(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/os/Handler;

    move-result-object v5

    const-wide/16 v6, 0x3e8

    invoke-virtual {v5, v0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1107
    return-void

    .line 1110
    :cond_37
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "code="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "TnPackageManagerServiceEx"

    invoke-static {v7, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    invoke-static {}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$sfgetMCC_MNC_EXCLUDE_MAP()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v10, "-"

    const/4 v11, 0x3

    if-eqz v8, :cond_f8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 1114
    .local v8, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map;

    .line 1115
    .local v13, "mccmncMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-nez v13, :cond_73

    .line 1116
    goto :goto_5b

    .line 1119
    :cond_73
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Set;

    .line 1120
    .local v14, "mccmncSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez v14, :cond_80

    .line 1121
    goto :goto_5b

    .line 1124
    :cond_80
    const/4 v15, 0x0

    .line 1125
    .local v15, "isContains":Z
    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_85
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_db

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v12, v17

    check-cast v12, Ljava/lang/String;

    .line 1126
    .local v12, "mccmncSetItem":Ljava/lang/String;
    invoke-virtual {v4, v6, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 1127
    .local v9, "mcc":Ljava/lang/String;
    invoke-virtual {v12, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_c7

    .line 1128
    invoke-virtual {v12, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 1129
    .local v6, "mccmncSetItemArray":[Ljava/lang/String;
    array-length v11, v6

    move-object/from16 v19, v1

    const/4 v1, 0x2

    .end local v1    # "prop":Ljava/lang/String;
    .local v19, "prop":Ljava/lang/String;
    if-eq v11, v1, :cond_ac

    .line 1130
    move-object/from16 v1, v19

    const/4 v6, 0x0

    const/4 v11, 0x3

    goto :goto_85

    .line 1132
    :cond_ac
    const/4 v1, 0x3

    invoke-virtual {v4, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    .line 1133
    .local v11, "mnc":Ljava/lang/String;
    move-object/from16 v20, v2

    const/4 v1, 0x0

    .end local v2    # "codes":[Ljava/lang/String;
    .local v20, "codes":[Ljava/lang/String;
    aget-object v2, v6, v1

    invoke-virtual {v2, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d3

    const/4 v1, 0x1

    aget-object v2, v6, v1

    .line 1134
    invoke-virtual {v2, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d3

    .line 1135
    const/4 v15, 0x1

    .line 1136
    goto :goto_df

    .line 1138
    .end local v6    # "mccmncSetItemArray":[Ljava/lang/String;
    .end local v11    # "mnc":Ljava/lang/String;
    .end local v19    # "prop":Ljava/lang/String;
    .end local v20    # "codes":[Ljava/lang/String;
    .restart local v1    # "prop":Ljava/lang/String;
    .restart local v2    # "codes":[Ljava/lang/String;
    :cond_c7
    move-object/from16 v19, v1

    move-object/from16 v20, v2

    .end local v1    # "prop":Ljava/lang/String;
    .end local v2    # "codes":[Ljava/lang/String;
    .restart local v19    # "prop":Ljava/lang/String;
    .restart local v20    # "codes":[Ljava/lang/String;
    invoke-virtual {v12, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d3

    .line 1139
    const/4 v15, 0x1

    .line 1140
    goto :goto_df

    .line 1138
    :cond_d3
    nop

    .line 1142
    .end local v9    # "mcc":Ljava/lang/String;
    .end local v12    # "mccmncSetItem":Ljava/lang/String;
    move-object/from16 v1, v19

    move-object/from16 v2, v20

    const/4 v6, 0x0

    const/4 v11, 0x3

    goto :goto_85

    .line 1125
    .end local v19    # "prop":Ljava/lang/String;
    .end local v20    # "codes":[Ljava/lang/String;
    .restart local v1    # "prop":Ljava/lang/String;
    .restart local v2    # "codes":[Ljava/lang/String;
    :cond_db
    move-object/from16 v19, v1

    move-object/from16 v20, v2

    .line 1144
    .end local v1    # "prop":Ljava/lang/String;
    .end local v2    # "codes":[Ljava/lang/String;
    .restart local v19    # "prop":Ljava/lang/String;
    .restart local v20    # "codes":[Ljava/lang/String;
    :goto_df
    if-eqz v15, :cond_e8

    .line 1145
    move-object/from16 v1, v19

    move-object/from16 v2, v20

    const/4 v6, 0x0

    goto/16 :goto_5b

    .line 1148
    :cond_e8
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1149
    .end local v8    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    .end local v13    # "mccmncMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v14    # "mccmncSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v15    # "isContains":Z
    move-object/from16 v1, v19

    move-object/from16 v2, v20

    const/4 v6, 0x0

    goto/16 :goto_5b

    .line 1152
    .end local v19    # "prop":Ljava/lang/String;
    .end local v20    # "codes":[Ljava/lang/String;
    .restart local v1    # "prop":Ljava/lang/String;
    .restart local v2    # "codes":[Ljava/lang/String;
    :cond_f8
    move-object/from16 v19, v1

    move-object/from16 v20, v2

    .end local v1    # "prop":Ljava/lang/String;
    .end local v2    # "codes":[Ljava/lang/String;
    .restart local v19    # "prop":Ljava/lang/String;
    .restart local v20    # "codes":[Ljava/lang/String;
    invoke-static {}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$sfgetMCC_MNC_INCLUDE_MAP()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_108
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_191

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1153
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    .line 1154
    .local v5, "mccmncMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-nez v5, :cond_11d

    .line 1155
    goto :goto_108

    .line 1158
    :cond_11d
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Set;

    .line 1159
    .local v6, "mccmncSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez v6, :cond_12a

    .line 1160
    goto :goto_108

    .line 1163
    :cond_12a
    const/4 v8, 0x0

    .line 1164
    .local v8, "isContains":Z
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_12f
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_17d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 1165
    .local v11, "mccmncSetItem":Ljava/lang/String;
    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-virtual {v4, v13, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    .line 1166
    .local v14, "mcc":Ljava/lang/String;
    invoke-virtual {v11, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_16f

    .line 1167
    invoke-virtual {v11, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 1168
    .local v12, "mccmncSetItemArray":[Ljava/lang/String;
    array-length v13, v12

    const/4 v15, 0x2

    if-eq v13, v15, :cond_150

    .line 1169
    goto :goto_12f

    .line 1171
    :cond_150
    const/4 v13, 0x3

    invoke-virtual {v4, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v15

    .line 1172
    .local v15, "mnc":Ljava/lang/String;
    const/16 v16, 0x0

    aget-object v13, v12, v16

    invoke-virtual {v13, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_16c

    move-object/from16 v16, v1

    const/4 v13, 0x1

    aget-object v1, v12, v13

    .line 1173
    invoke-virtual {v1, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_179

    .line 1174
    const/4 v8, 0x1

    .line 1175
    goto :goto_17f

    .line 1172
    :cond_16c
    move-object/from16 v16, v1

    goto :goto_179

    .line 1177
    .end local v12    # "mccmncSetItemArray":[Ljava/lang/String;
    .end local v15    # "mnc":Ljava/lang/String;
    :cond_16f
    move-object/from16 v16, v1

    invoke-virtual {v11, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_179

    .line 1178
    const/4 v8, 0x1

    .line 1179
    goto :goto_17f

    .line 1177
    :cond_179
    :goto_179
    nop

    .line 1181
    .end local v11    # "mccmncSetItem":Ljava/lang/String;
    .end local v14    # "mcc":Ljava/lang/String;
    move-object/from16 v1, v16

    goto :goto_12f

    .line 1164
    :cond_17d
    move-object/from16 v16, v1

    .line 1183
    :goto_17f
    if-nez v8, :cond_184

    .line 1184
    move-object/from16 v1, v16

    goto :goto_108

    .line 1187
    :cond_184
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1188
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    .end local v5    # "mccmncMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v6    # "mccmncSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v8    # "isContains":Z
    move-object/from16 v1, v16

    goto/16 :goto_108

    .line 1189
    :cond_191
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_198

    .line 1190
    return-void

    .line 1193
    :cond_198
    iget-object v1, v0, Lcom/android/server/pm/TnPackageManagerServiceEx$6;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmHandler(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/server/pm/TnPackageManagerServiceEx$6$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, v3}, Lcom/android/server/pm/TnPackageManagerServiceEx$6$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx$6;Ljava/util/Set;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1196
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1197
    .local v1, "disabledPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v2, v0, Lcom/android/server/pm/TnPackageManagerServiceEx$6;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v5, "enterprise_edition"

    const/4 v6, 0x0

    invoke-static {v2, v5, v6}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 1199
    .local v2, "busnessEditionFlag":I
    const/4 v5, 0x1

    if-ne v2, v5, :cond_1c8

    .line 1200
    iget-object v5, v0, Lcom/android/server/pm/TnPackageManagerServiceEx$6;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v5}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$mgetInstalledDisableAppsForBusinessEdition(Lcom/android/server/pm/TnPackageManagerServiceEx;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1202
    :cond_1c8
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1f2

    .line 1203
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tryGetMccMnc, disabledPackages="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1204
    iget-object v5, v0, Lcom/android/server/pm/TnPackageManagerServiceEx$6;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v5}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmHandler(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lcom/android/server/pm/TnPackageManagerServiceEx$6$$ExternalSyntheticLambda1;

    invoke-direct {v6, v0, v1}, Lcom/android/server/pm/TnPackageManagerServiceEx$6$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/pm/TnPackageManagerServiceEx$6;Ljava/util/Set;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1207
    :cond_1f2
    return-void
.end method
