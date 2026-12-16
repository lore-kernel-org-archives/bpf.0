Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419259;
	b=iez109CD1RzIP1SA2QXYr41l3+zVZaOl75PzIivg3QVW6ruWQkBxBPoXjYm48bW3IzfU
	 g9PPlsIvTK8pw6qmYQ2k24FFdlGkncnn/9gnGKFqz4I+nvqhcnsuMZKTGGYBVIKUQz5fM
	 17T2dgtCnjr4v4t5MT8dNY9NioFztH4tCsdArmzmax5tGJTjtj04fbUA0KoprsbJMwvDn
	 kYYzjGe5Du2BtFhvN9tf4axn2zChKdgvmJLWIoD01N4uFknPJSMnuvgx5d+oM/u5jQGaL
	 C1D6g1TOA5FixM4J5TqPhJOfarKEEECK8cf1lO7eMsS63Q5xv8hvebEEf1GcZGW3o+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419259;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=BssBry0KADQsWnuVI8WjIrQr/09xNUIQw4UkCTA0Nd0=;
	b=jRGKhIGqz0pCP4dDqB/gnS66i+ZFFxTW8CdsLCXxDYTiKaGY73kkIlo4ClFBBq6zHCdc
	 SxSHSgFBzvqxJFemQ1akPBvlCt0A3OXEYZc6a4iVUQFxqFVaW1D8DFplc1gBQSRoAomaX
	 RFB1uFyN/mQbCX9C50axHCgrPwiDK6bTNP0gDmRy5IB/CSyDjccIiQq0YjX72OwQ6/jZl
	 P5L2Xfw964TQ0osZDoRVqatC5UnbFoHvYgyiyvuJLSeNJa8aYYrEMyP9579hnDMXSwK1/
	 4tFPhWyRgiUC7Z67R9aS9IFPQxt2qBmjWUrskpN3q7Axr4Ca6ocJcKII1vnqMRnxe7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QTyp6Dqb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8530606A321;
	Wed, 16 Dec 2026 11:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8530606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QTyp6Dqb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797419259; x=1828955259;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=BssBry0KADQsWnuVI8WjIrQr/09xNUIQw4UkCTA0Nd0=;
  b=QTyp6DqbuZ8/pF++m+Vq6OAm92PXz3hZBoOq0ExDreGrTQEYFrKwhA26
   4hoXd4zxD7Ad/rZi6OaIgUXrxmok5j/p3Mp3ea69yMZj0vM9GL7GCm9pE
   8pYUDZp1swV2GjVSTkJ9BfThSK6Iklrs70/6PsV0ZWy8JEZQciAq+y3ET
   a3ttijgneWbROp9QP+bb5PZiW8pnfxVz1biqbrwnsLuuF66ZGK99JtkOZ
   lpV6O1sXpy4FmWoQmSV6fotLWqRP3Pjf6KpyfzTZlwq4GH+XnfpRdrSeK
   CbzOwu3ZELn5daaYigWJTcjzbO6jYkMRP1ymu5IZ0Kn8SuaovZ1gFbGuH
   w==;
X-CSE-ConnectionGUID: ob6bEOLpTzGumDPmfqBuOQ==
X-CSE-MsgGUID: kfB3bD8uR3ua5BUPN+1IpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6574090"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6574090"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:07:38 -0800
X-CSE-ConnectionGUID: t94uLYp0Srm7CeBVYy4iEg==
X-CSE-MsgGUID: /nSqWHOwTh+F0EhZP4FP9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17108767"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:07:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:07:36 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 03:07:36 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.48) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:07:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IFDbmsauPPas9eZ8lzW5gUdnqhIzWQbVDof2x8y3PWu9ijb66r+l6aMgGwi+N+/BGYl+TJrFRFy27evQ8/rUU5XZwpts9yPar+Q+00S7gAG/OkgVwuoj5/JgSl4ocY4oELfQGwZqAuanZfZzemmmWnlixgXDNYOjjILeU9W9TlENAXJ3t8j6Gb4N/N8he1FenvnZmB2xNwdIjavQcIIKwGKfTDkHwFynDPrd9FLMIUNe80ZEKcP3nCIKlIrIOG+A6MGFYxqqwyM6zNhAK6wvqZNJNN8hY99fMMYnVg/e5003KPJWwe8ioLPlO31Hf0AxF29XyLxdZFYgHJD7mTmZUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BssBry0KADQsWnuVI8WjIrQr/09xNUIQw4UkCTA0Nd0=;
 b=DYVOtuqLgdHa3uDa/dch85L3Mi90wfjsetVmpjd/RkUqcSSeniJ0VZYUolV3BMxbv7oSnef1Yoy8cYvXqNGBnNHrMkzsRaZB7vikMRCTTbFO0X31Wny/6RQyZmbYu72EB6yRDh/M6zm7EhzggA3tC2Qy0zR/g0N0vlvUkCdOMpzA+Jm5QSM44RhduzwfwZuezO68EUpgrfNKqLPGqAkhiaTaHK/clHlp/1r9Wrq3cc+EN5KzXTMhCj5HbMHIBofB5moHnn3hWWL71Frfnvr3rXc4M9Nrdih99weUAMF+8FO8gHP5gwPtyeWTOPE2Vlnk2Kl3CQXZD5MoYs0zsevAQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by PH7PR11MB5793.namprd11.prod.outlook.com (2603:10b6:510:13a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Wed, 16 Dec
 2026 11:07:34 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 11:07:33 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: Antonio Quartulli <antonio@mandelbit.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Janis Edvarts
 Lacis" <janislacis06@gmail.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
	<sdf@fomichev.me>, Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, "Kurt
 Kanzenbach" <kurt@linutronix.de>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, Heiner Kallweit <hkallweit1@gmail.com>, "Joe
 Damato" <joe@dama.to>, "Rafael J. Wysocki" <rafael@kernel.org>, Sven Auhagen
	<sven.auhagen@voleatech.de>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net v9 1/6] igb: don't wait for RTNL when runtime
 suspending
Thread-Topic: [PATCH net v9 1/6] igb: don't wait for RTNL when runtime
 suspending
Thread-Index: AQHdjUf1/J3C4NvVQ0yTMflds9yo3LdfgKjA
Date: Wed, 16 Dec 2026 11:07:33 +0000
Message-ID: <PH0PR11MB590273FE4A427DFF43378C63F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-2-antonio@mandelbit.com>
In-Reply-To: <20261216102346.2580138-2-antonio@mandelbit.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|PH7PR11MB5793:EE_
x-ms-office365-filtering-correlation-id: 45fd7b32-c35e-42be-6621-08df5b64c913
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|23010399003|376014|1800799024|366016|4143699003|56012099006|11063799006|38070700021|22082099003|18002099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: uxqtQxX15lJif5My2ZgRIoz5cMESCJzmzL+8MFMOXsZrQ+H0GW2ll7XYQwxMkhz0/q0R+x8nyV1gF2utJMFUADwjqp1Z/OvbnQoAwMylr9cV+duoumxwS63THXZ0/Pw7lw3P+G4KdDoUczl0cEDKzp7PID1UqEOlCJSjdbKfaahBrO6zTGSO326E5k2hzue0RjfbsV84bDbk6M2jcLbI5fZPzyFTT0AJxDYA9wA/drx8bIoOXvLsSTWnkiAiI3/ZWZHWvfJi/fDDHH84EHEBEFpW/5AyuXlW0jVkw8HB2viDqHQpMawTcHoUQpds+4WvneM6g1z2CMMqjD64yTevb/iSoZo3cA/M3HoYqDyG3kzECB9mbiu2p/nq9AGK4oGiWPVWCEvZHC/hMJaVNApYuZDzitp9GMleQOHoEYdKIlRZppFGkVLpi7LmBPQEeQoEyEwN7nj2ScHs7sWssxIRRDeO2BFDBwVc+sw7fnag4fs5FcWGecTwlD1KizHiE9uUn0UTpPP0Dy5VQbhSr76onSP65qk1NMV0klgFJdee/zkXDN+Wa5Lgjd3Krd6BNDQu+N1sHF9qqSfic/KBBKzQWtLgu/vOy+PY4TqYP6LwqtrxUMRg4w2gKM3Jbf83i8yrbEiNZLioo9+uj/3bJQBNBjug0LDF1weASmyVndbjNRu7SWBzG/tioE8z8LFPkiFKUPBxqAQKsOLu/MXZpvM6LCXrKc58+pc3ZN1V7lKmbAY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(4143699003)(56012099006)(11063799006)(38070700021)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?l9WLR++EC/8EUgOXhNzS/uo8JAdelojEPJksCpakpVmJhIsmYtXFZGGUwjNv?=
 =?us-ascii?Q?lX3aRS9r2bPf5a89uUUuVVyxawUa0Zcb9y3oBBWaNQjkU2OHY7c9F1q9Y4cA?=
 =?us-ascii?Q?ip/Lyao1/fR4nP9vXlFp2aLDm6c6IXn9ne5/mpzVtOQGm851UIsCi/h+SLze?=
 =?us-ascii?Q?vK1kCGr9jRV4UF5zvZhw0RRm6oB45+UbDfzyVOZhmHVz5be7JtyUBnlfhIYJ?=
 =?us-ascii?Q?vTNqdAJsOQsRxFmXAj1iTH1c7qmX2tPwmT1vvhC/1MYBw13PuikA9Bhe0K8d?=
 =?us-ascii?Q?ttua62a6v2yYZ7gZO5UAzRB91ib0MCwupsEyH7zhm9XP6Shl7NKZtwP0CFzA?=
 =?us-ascii?Q?OU7AYzdbKv3dnJ6YqKhoYRHbwjywzRZbFARplFOPdyFEOnE6NDlxxMSPg2zx?=
 =?us-ascii?Q?2zY4odr1rk+F+4hBPQjhoT9cVnRIfSpB7ZB039ilz00H8lMnvR2eWg5cfyNz?=
 =?us-ascii?Q?NFPC1bdM92ymkcAgkJZuCExepHKoVD9g3kwIzaL0z75XwKBv+AlMy3zIISuF?=
 =?us-ascii?Q?H/43tl4acPOYfhTFp09KH5WnfI+eYKUCtkeT5c0pHwjP55DGZi/QbK/pe9bQ?=
 =?us-ascii?Q?Ydb2KEDd2G/1aqHYXBkXZDDJX+TX9NeBrGpnicyHxXlDuGVZJMJNdoKXEyEt?=
 =?us-ascii?Q?JCOz2Qat59Mko0KIW1QWdOWSxuCHxCHdq1v3zKsjPErCIRDB4iFsOx/YUuxp?=
 =?us-ascii?Q?OaaklxBZW1LtmSDFgEQbN7bUgcyV7OmNhgWugQjUrx7Rk4AVoMTraURvXmaV?=
 =?us-ascii?Q?sBMtrAZ44EbMBte+mANVNH0YFtXCugDYIluf9vlFrukBrM7v7JMeu9t+3hb1?=
 =?us-ascii?Q?QvUTrrkrbGg2VHfFvUG9iPO2pemWGlMEBg+ifB05xpzKnn+mwovn6JOY7/c5?=
 =?us-ascii?Q?n39ldz0TNMKbXOhYGcO3PnabOhkK30I5Gk1aJNztAV+hZcyPoMK89YI0sWJQ?=
 =?us-ascii?Q?Ttmq2LVHgQcCKDXeQQIFrb/SqW4Vjc3vWD0dZfWPDi12vOHtvRLwpCUyuSXh?=
 =?us-ascii?Q?4X75E24z1bxHL4OqW2B0oKcNuZpKBPKX9Z+RKshPuFEnVRjEkjoP5nLPI16L?=
 =?us-ascii?Q?Sv6MnHFMGO5L5W01jhkfaSZmcTznpJyP6BCuXC03KS4aZl4MqThgwjsc41FO?=
 =?us-ascii?Q?g276+GtoSyJO8gBtEa4zMA8Nex3V4kQDln2FHjaoU8Mb9qI73jsPAp18+EqM?=
 =?us-ascii?Q?E2yOPaoRxUL+EGh1fdkHWn8dd5meNzIvWFx7Ei4bYoQyw0IUSi/h05eKEOPT?=
 =?us-ascii?Q?BmmAFcnsMO5HwLKLhFFV6otpAVs9209Jjc393wrXBAqckjcGd11dXLSniubl?=
 =?us-ascii?Q?UKk+U6PgaxIJraySAppHGinTo7YankNzt+9Wo9J1fc2pS9VRbzgxq3aqzjSO?=
 =?us-ascii?Q?r/GioHnsIj1MWEEP9xMnAT1vm3axeaN0PfTgmzX6Prsy2T7oe5+PZBErmhGT?=
 =?us-ascii?Q?YsNP0BVdvhswNelCMTa1scnxCkKIq6/8eBdY9WjwMdhqRCxVhCK8P+oJBWsC?=
 =?us-ascii?Q?mtXYSd3XE0elI3i8isMv0ah9SNnwURL9U3GE6LdlvfIUr795WVFbjEUm0EKy?=
 =?us-ascii?Q?QqjrG++aglFGyysYj8nK6XzKC3CJCYUi5tz8gCHs0IEHhkg0NDkf76rLhjhB?=
 =?us-ascii?Q?bJqlp0s/mEFlSxdJSWV1hCgUE+8baBF+qOEOpkNWoxbSVh4XGapIQkNS5uI4?=
 =?us-ascii?Q?AkRwYZ5Firh8w2Qy/1Ri7KAYjHYTgxjAyQ3/V+AEtPmijOn+FS6P+YeZMMYs?=
 =?us-ascii?Q?66FEsn1+gQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: WpBxnLrTbuv20Dztq83/s1aFePzRZB7calukiQkBVHpZ9hp7HTXVJHw2sYISBP9oov7qzk8nGXgfq7VfvEcwJ/bSfnEahL8cwjpl0NeWTmMiEaT5UvJHRm3AJ524DY1uFJ9NsQtqhmz65YSQffoxsxbjBODNmXDXsVb4Mu1MOeiherx2YZ5bC6VeD6nj4YmH7bkde9DUwFuv/KjYxWSJrN5YKvUG/LKgTuhPyB7iaRIwOWA8ojm7nuJ94xARc3lif4LF033H1pQjbNIjwKdiaUqPWATCSPA90AQgRq36REVUBIC/gvDyfFKoYPwe9iQqE6xQ1GR4bVdIL/xafIpZ/w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45fd7b32-c35e-42be-6621-08df5b64c913
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 11:07:33.7271
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Jj4NTRaqQWyAklirxoVHs2xZhDgJh8/NwanZOi1iOgc9iMFPdiD5ULgFHE7UKGpoh2/jF8Os+X8JNI7taMTms4ThxK5Ibbv3tieyYUoGTqU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5793
X-OriginatorOrg: intel.com

From: Antonio Quartulli <antonio@mandelbit.com>=20
Sent: Wednesday, December 16, 2026 11:24 AM

>The PM core marks the device as suspending before calling
>igb_runtime_suspend(), which takes RTNL. An RTNL holder that resumes the
>device meanwhile, e.g. ethtool, igb_open() or igb_close(), waits for the
>suspend to end, and the suspend waits for RTNL: both hang, with RTNL
>taken.
>
>The suspend still needs RTNL, as it closes the interface and frees the
>queues. When runtime suspending, only try to take it, and return -EBUSY
>if it's taken, which keeps the device active. Retry from a work item:
>once the failed suspend is over, an idle check schedules a new suspend
>if the link is still down.
>
>Fixes: 9474933caf21 ("igb: close/suspend race in netif_device_detach")
>Cc: stable@vger.kernel.org
>Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
>---
>v9: the retry work waits for the failed suspend and asks for an idle
>check, instead of resuming the device, which could wake a device
>suspended meanwhile (Sashiko)
>v8: move the new work item to the bottom of struct igb_adapter (Sashiko)
>v7: no changes
>v6: new patch (Sashiko)
>
> drivers/net/ethernet/intel/igb/igb.h      |  2 ++
> drivers/net/ethernet/intel/igb/igb_main.c | 28 ++++++++++++++++++++++-
> 2 files changed, 29 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/i=
ntel/igb/igb.h
>index 8c9b020..55c542f 100644
>--- a/drivers/net/ethernet/intel/igb/igb.h
>+++ b/drivers/net/ethernet/intel/igb/igb.h
>@@ -676,6 +676,8 @@ struct igb_adapter {
> 	struct vf_mac_filter *vf_mac_list;
> 	/* lock for VF resources */
> 	spinlock_t vfs_lock;
>+
>+	struct work_struct rpm_retry_task;
> };
>=20
> /* flags controlling PTP/1588 function */
>diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ether=
net/intel/igb/igb_main.c
>index d4a897a..40affe4 100644
>--- a/drivers/net/ethernet/intel/igb/igb_main.c
>+++ b/drivers/net/ethernet/intel/igb/igb_main.c
>@@ -119,6 +119,7 @@ static void igb_set_rx_mode(struct net_device *);
> static void igb_update_phy_info(struct timer_list *);
> static void igb_watchdog(struct timer_list *);
> static void igb_watchdog_task(struct work_struct *);
>+static void igb_rpm_retry_task(struct work_struct *);
> static netdev_tx_t igb_xmit_frame(struct sk_buff *skb, struct net_device =
*);
> static void igb_get_stats64(struct net_device *dev,
> 			    struct rtnl_link_stats64 *stats);
>@@ -3426,6 +3427,7 @@ static int igb_probe(struct pci_dev *pdev, const str=
uct pci_device_id *ent)
>=20
> 	INIT_WORK(&adapter->reset_task, igb_reset_task);
> 	INIT_WORK(&adapter->watchdog_task, igb_watchdog_task);
>+	INIT_WORK(&adapter->rpm_retry_task, igb_rpm_retry_task);

Looks like some kind of w/a, not a proper fix. We are covering the
deadlock, not eliminating the cause of it. Probably would be better
to have proper refactor of runtime_suspend implementation.

Adding dedicated workque for each possible deadlock case is not
a direction we want to go i believe

Whats the motivation behind this patch? It was added to the series
because Sashiko fired with a warning for this as a preexisting one.

>=20
> 	/* Initialize link properties that are user-changeable */
> 	adapter->fc_autoneg =3D true;
>@@ -3889,6 +3891,7 @@ static void igb_remove(struct pci_dev *pdev)
>=20
> 	cancel_work_sync(&adapter->reset_task);
> 	cancel_work_sync(&adapter->watchdog_task);
>+	cancel_work_sync(&adapter->rpm_retry_task);
>=20
> #ifdef CONFIG_IGB_DCA
> 	if (adapter->flags & IGB_FLAG_DCA_ENABLED) {
>@@ -9501,7 +9504,18 @@ static int __igb_shutdown(struct pci_dev *pdev, boo=
l *enable_wake,
> 	u32 wufc =3D runtime ? E1000_WUFC_LNKC : adapter->wol;
> 	bool wake;
>=20
>-	rtnl_lock();
>+	/* The PM core marks the device as suspending before a runtime
>+	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
>+	 * waits for the suspend to end: waiting for RTNL here would deadlock.
>+	 * Only try to take it: -EBUSY keeps the device active, and
>+	 * igb_rpm_retry_task() retries through igb_runtime_idle().
>+	 */
>+	if (!runtime) {
>+		rtnl_lock();
>+	} else if (!rtnl_trylock()) {
>+		schedule_work(&adapter->rpm_retry_task);
>+		return -EBUSY;
>+	}
> 	netif_device_detach(netdev);
>=20
> 	if (netif_running(netdev))
>@@ -9666,6 +9680,18 @@ static int igb_runtime_idle(struct device *dev)
> 	return -EBUSY;
> }
>=20
>+/* Once the failed suspend is over, igb_runtime_idle() schedules a new on=
e if
>+ * the link is still down. A device suspended meanwhile is left alone.
>+ */
>+static void igb_rpm_retry_task(struct work_struct *work)
>+{
>+	struct igb_adapter *adapter =3D container_of(work, struct igb_adapter,
>+						   rpm_retry_task);
>+
>+	pm_runtime_barrier(&adapter->pdev->dev);
>+	pm_request_idle(&adapter->pdev->dev);
>+}
>+
> static int igb_runtime_suspend(struct device *dev)
> {
> 	return __igb_shutdown(to_pci_dev(dev), NULL, 1);
>--=20
>2.56.1


