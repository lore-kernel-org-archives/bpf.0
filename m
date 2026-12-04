Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395906;
	b=1V7fMijoJgtdMcmAOXqtUl2wlL5U9g4sakoNKZFty5kIxzIlNxHMvRj68FrlYg3LVndq
	 qPvt0MmT1v/jgGGElPIbqxiQ1TfSYtDgwMGvH37KcaNMddxV+NpQ9sATSZNSwNhUN7zpP
	 1iN2pF7sIYZYcVhzwBAhug+hcMMxTik/JcswJPHi+221urtyMiwtqIqHifkgn67ASbuu3
	 QnWEzLAuNncdI13Uxpp7QJ/6cl7/LzUQetMwleOyOl1aBsMPTAz/F4YA6rJInb/GqMbii
	 h0vUDV+4UDq7UP7ChdR28BU/KG4v+rmBgblTcTc8WwWCMc0GXULFyrTrruuJ4UCy6eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395906;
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
	bh=9SWTHRWsOU/lRN0rhQo50Fronbg7/1Eqsiy3SdcQ2kk=;
	b=ONfCyAO2wYma6Pokbjcx22DmX0uMCGh4h8WqL/oJMO/DTF/GB1ztuN5qtZJUQ43Wxt1I
	 PhAsLlY5fBZQCWTzUEPtuenHCOpqiTDYoIF8GyFMxtefpMY7YrpmGBogMys+iFJ5sr2vP
	 wXGg3x2jzbp3bnCr8FXK9Zpxw/GLSfTqE6z370MblRYp+8OSKudL0TB32bWJgknksCcbv
	 H3gur6Yau1IWdedv2vyFR3LXmWqcxd7Mjvkm4J5pHZ8NX9nwgHkTqFKmi1uYilRZGBS+2
	 ORwd5YKIEAGXK6yh3PQfYV0PMeazfi6Rj6BMIyq6Y3MHxjbC+91yGp0vteA2kcssEmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f0sPIZl8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F61606A322;
	Fri,  4 Dec 2026 14:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f0sPIZl8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796395905; x=1827931905;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9SWTHRWsOU/lRN0rhQo50Fronbg7/1Eqsiy3SdcQ2kk=;
  b=f0sPIZl8Stj2bo5WHGIGvdNjSkoP+O3Z0B7nvRpqvxiZ85HvUpl+zOYQ
   dn6Ec/ZLOLNEV2YjDacCTFBIZ6+Svg3XeD72Ha0KwjR8e7InTd2Jopld+
   HMq9Aj/MsMsk5qXt3tUafdqqxzVIr1lqkNc2Oi1xvtcNhaNXl02EMjBMW
   ggpC5dpC4A5h+KeF6/8zuYa2wXIlcwKdluf63YtgeRdWqh1y7h4M7ttXU
   SLXnLe3wnnmoouD+BWLJg5gwfXv0cl2jZt7jPZUXchBOjK3Ug9oSxiToY
   CI/onsJtSIbaFVMVelVawlEDkn2p33zAQ8an8c72xSjaDYWG9TXdviqxD
   g==;
X-CSE-ConnectionGUID: rr2jUxivTV6kvQ0SuwT1UA==
X-CSE-MsgGUID: qH69dZxqTzmRuuPpiq0ZjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5377516"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5377516"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:51:44 -0800
X-CSE-ConnectionGUID: sVusUicmR5KSeap2MvP2UQ==
X-CSE-MsgGUID: tefZukAoSOKcmUe6hKTuWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14002378"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:51:44 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:51:43 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 06:51:43 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.12) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:51:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qqP9VOSd4//Ax8MjUCKF5JzeZMGOgWHOFQyWL8XSFZ+JVnQnl54F9fIE3gC2VldwoEJYa3S5c8tqKMDMT6x+7GZXMREg51y15ixn8+zp+KIyxcSiFMvRMU0B1MeDq+aEMPqDOykRfWy8NMwkFJhhgI440SXMUU8K+/S6DPwzSnWxvtF4/AUqP51X5rkVAM9a0mlDCGjLbHwJH5TyUe6RBChltO/6Le5/BuPvDR0pbrHw/YHJnf0hp1JfSOqLPb0twRvSf5mjTNo2pKPbwvjshuxVxvRN3xV4deyBWioTeKPrLs/lC4iFq8EZ1L1NvDjFtM+AMUm3gHwHVEFA/RV/kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9SWTHRWsOU/lRN0rhQo50Fronbg7/1Eqsiy3SdcQ2kk=;
 b=qCsv1qFLRSi/bdUSiDJA+JKVtzI/NNwrKXAc8rSERQ20ccvxMa596T24afCxldvr/6bnmKsD9sdWTKg5y6ouJG3e4SsgIoRbGhjyf0FTeSKM8K3evplmnzUShVN5jHRQ4KIQqD2jlLyDj6FvGeS0OFNYeLA86NJWh9QnNj2vsX8drEysBCmAx2yd++KHf8mg8xN8cAFPNAd6iBJO7/Ha92ChussSiMluAy7PHRylCqO1oVnzJb6hLNN7zHsH4/OcNkPXXU/GPjD+Yj2l4wIMTCpS67s5v5W6q2FNQ6E6xO5VPdFHpYRxQDSJTQNECcQnMhumI6QzxxEBuZQ5BQO1DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by DS0PR11MB190939.namprd11.prod.outlook.com
 (2603:10b6:8:4ea::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 14:51:40 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:51:40 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, "Karlsson, Magnus"
	<magnus.karlsson@intel.com>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, "Lobakin, Aleksander"
	<aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko
	<andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>
CC: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong
 Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	=?utf-8?B?Q2zDqW1lbnQgTGVjaWduZQ==?= <clecigne@google.com>, "Michal
 Swiatkowski" <michal.swiatkowski@linux.intel.com>, Sriram Yagnaraman
	<sriram.yagnaraman@ericsson.com>, Kurt Kanzenbach <kurt@linutronix.de>
Subject: RE: [PATCH net v3 3/4] intel: Copy the exact length of XSk packets to
 skbs
Thread-Topic: [PATCH net v3 3/4] intel: Copy the exact length of XSk packets
 to skbs
Thread-Index: AQHdgwzJjK0dYrkWJk+3xOpSkbNkhrdM98IA
Date: Fri, 4 Dec 2026 14:51:40 +0000
Message-ID: <CH3PR11MB5668958D634847FC2CBAB46BEAE54A2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261203095647.3448925-1-bjorn@kernel.org>
 <20261203095647.3448925-4-bjorn@kernel.org>
In-Reply-To: <20261203095647.3448925-4-bjorn@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|DS0PR11MB190939:EE_
x-ms-office365-filtering-correlation-id: 51f5ffdf-cba9-43da-d914-08df52161adb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|5023799004|11063799006|4143699003|261009223027099003|921020|18002099003|22082099003|56012099006|10067099003|261021130227099003|261102123227099003|261022115727099003|261021121427099003|261022105027099003|261021123027099003|261021133027099003|261026130827099003|261026140227099003|261021135927099003|261022075727099003|261022113327099003|261026135527099003|261028144727099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: 1JHgTYvs4UrJPTIAq4FUHKOqd4clDx6N0hDr6+qikrsFueBF6uVSIQv/LZ7fuIq1h0BV6k7K2UrDHEvuHVBjgSbtUUV5FzDQEooT1sX5nHGCcWolfPymbPvVtdzhUE8wgcKrO0DY6ibKYHu+1vuLrmxXHGZCmDLslv3kIQWDeRIZ7RdfDxH7BYtppGP/xWNSMNTB7HmZG1aPRvHBUbvtrZgxlW1FrKDWL7524+Jrep2Q/nPwDbXVRyI6ZfBwG83TXh+SjF9GpRQnwRgYChIHGQFPQFYy+wpsXNRipegsvJKsbGRP20SZ8A8wy3vW05NYQUoi8XccnFgI3J+xaarUB7cWwwgYb8i5CCqhOI0JvQntftfCwJ5GpIfwQp3R4Ho/OFmwzhnIvMd8VMY8O2ps5JRDXDWOZYcDAKbm4prfRA29BeNYeTXduHKB6Ypi9hS41I9pCMmGdUGk5hKTvnYmkvyWBNpXGiwgILXI30AyztbnhQmIAc0MlRIPmNcFYBRU8FxUgioPnmzPiiiBVSWK+6+lJJu5hICrCAVBh7Ufwmdti7PmHFMXz+3wJkplQCrHpjQPWlN7FTVefLUbUk6mYwLQK6L0ZAZv51+/lIHeT6hEAUxAZoBXkJ9hZtx62mRQ3Ho4mseOMeJspggxGbJiERueFByUjAYrpYaBItGxYABYFnM6xrZCZmGpQmf8wbHOxmCIb8G5tnO2As0VWpvp/yJh0NjFd0FY0lue6K4UnE4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(5023799004)(11063799006)(4143699003)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(10067099003)(261021130227099003)(261102123227099003)(261022115727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261021133027099003)(261026130827099003)(261026140227099003)(261021135927099003)(261022075727099003)(261022113327099003)(261026135527099003)(261028144727099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QjdKRWdKMGlYK3pTaHZhRTJBMnZVZzlBL09ST0pzZU0wZ1RGUkxWUFk1LzVS?=
 =?utf-8?B?dmF2cjdhMkhhYThweTVzSVV0a1UrRHhUcTNPZVJpRGJJZHZsSVpsVjA3S2la?=
 =?utf-8?B?R0padXlRTGlBaUFRVllFRStKTGFnMW10SDdZTFplZTBUZUdYWVlaSXZwcDNR?=
 =?utf-8?B?U0F1S1NnVCthYjZKT3l0WDBmdWRVc3lnMTVmYlRScnluTUpWMjBRZmF6SjVI?=
 =?utf-8?B?MnNkRXN4L3lYZytHdE5YYTBWWHB6MStRMkwvU2VOb0FyNUtvdzhDOEdRbzhU?=
 =?utf-8?B?RUlUR3l5NGpqd0M5R1BZN0p0bHFSbjkzSXVlVll5QzNqRVIvR21Oc2hCY1Zy?=
 =?utf-8?B?M0FmS01Vcm1yQ1phYWplSS8wbjFpTGhkRnpkMXlySnFQdTZUZ3VMWUNqcy83?=
 =?utf-8?B?bjlZNkg4MVBsWFZHZlBOUFpqanJaVUM2Z3ozaTRsdUtSZVFxcXNSYUp4ZUEr?=
 =?utf-8?B?Vys4Mjh5Yng0bG90VWZEOGNwQ0hhYm9IcTZZSCt4TU5ib3JwVjhETlBlVXVR?=
 =?utf-8?B?VHl6WThsRWVseEtOWTRwVW1BUUhtZmN3elpDTjFuZDBSajI4NHhySjBGT1BW?=
 =?utf-8?B?Q2pKTzhTRDZ6Tm5jb0VtYzNTcUx1R0ZQNHVkT0E1bW42MWtab0h5NmRRbDll?=
 =?utf-8?B?dy8xQVhGZHlST2NzWXorLzdnVkNXb2lneDUyRFZFRDlPc3BzajRhdDVqbnlU?=
 =?utf-8?B?ZVUxWjRNa3EzcmVkRHJFek9URFkrNENFeXp0SXNOTlZjc3VxWkNXV2R5dWdp?=
 =?utf-8?B?bElwOEVJR3ZibWQ4NE1uUnFuSHVBRUJZMmtONlNudEswd1hzL3QvSG9Obk9N?=
 =?utf-8?B?ci83WnhvcWdDc0RCWENjUDZ5TkJPSS90bjJiMHh3SlU5TURmREJraUVCQUNF?=
 =?utf-8?B?RVJYeVBwYitjRmlVcVJSbEZGL3krS1FsYnZXZjJ2TGRZZWdESDJFNXVBUzlT?=
 =?utf-8?B?WkhjNEJGUFl0YVUzOG9BYjFlT1ozSzdpN0ttRCtvdHp4TnR1TnZCTWFzaHNk?=
 =?utf-8?B?QnB5ODIxMlJLbUZaSzUrZXRYYisrajdyblIvdHBHOEQ0ck05Szd0MEowVSt4?=
 =?utf-8?B?aDRnUmF0K1IveEV4UThYdGJodng3eTFweVR6M0Q5cnJOUnRGV2VlWGtJdERr?=
 =?utf-8?B?aWtjUFlkT25nd01QeCs4U2JjdWlJdlVOak5ucENDWG80M3lUcnJSSEVVV2d0?=
 =?utf-8?B?MldTT0VrSUs2VXpmeHJEbFlxVUVOU3pxSWxyQ29DNHVMZmgvY3ArNHMxYmZp?=
 =?utf-8?B?dWJ6VTAvTW1pbW00b1MzNFVBRlhEZ0hTM3BYQjRCQlBLVFgzOUFPeGtNMk1o?=
 =?utf-8?B?eks1VHFIbC9scW5haTJYK2toVkZPWU1ONVdONzBTZWxjM3NiVEtqd1VhMHlP?=
 =?utf-8?B?VWNvM3FYbjVUQ2Rrazc0VVRDUVl2blhPdFRyZ3h1WUJpOEFCalZxS0lZTjQ4?=
 =?utf-8?B?MUw0S0V5M3ptTGdjWXR1eWR2SFhNcVVLeWRVZHNFQXg0MHUxM09rVXhJdHZ1?=
 =?utf-8?B?NnNmZVZyeHNGa3I4b0hoOGRhdWxPY3FNVDZpbDBRa1d0eCtTRmpRc2RkZllY?=
 =?utf-8?B?WFVCRG9Ccy8vNm9oaXl5R21aK3VZUS91dkFTWUFmRENidzhmY050Qmhja1FY?=
 =?utf-8?B?WCtpSWtwNXA3TnJzcWpFendGRFlYdFNrQUt2SGIzWTgyclJRb1ZBenQ5R3da?=
 =?utf-8?B?OTZldThzMzlSelVlNG03MFRjOVpHTHFJczlQZGl1MXdiRWhxcnlzb2hDR1ha?=
 =?utf-8?B?ayt0THFoWFFGRjBuOWoxNllxSUozeUJsTlpVa3JwT2NiWE9kdzAyZU54c3Vy?=
 =?utf-8?B?ZHZ2c3Z5TGx1WU1WNW9aeHVXZzVvYXBOanlVZ29mK2hhUitjTWFNcXhLT2JJ?=
 =?utf-8?B?eUdlMGgxb0lLVEMzWldHa3lOdE9uTTZIcG9IaTVmRzZBcW1DTHp4cG15QjRv?=
 =?utf-8?B?UFR2anNZcEQrODZ2dzh2Ykg5MDNpVENpcnBJUnM2anUyR1JzSUtvRU1DdHBl?=
 =?utf-8?B?VDhhcXNlNFFucFJQU1M0NkR6VTVnb2kyTzgxNUVFMXV6K1pWdGxkOXFsMU9K?=
 =?utf-8?B?Qkc1c3JyQmx6UGQ2ZTlYYTlOMjdHcTNvL21nV3VaY0RZRUFEYTY1OCt6RFMw?=
 =?utf-8?B?SE5Ob1pCU3hXaC9QWDdJakRMUDlLWndVUks3aFBpVWhuVnZGYXdYbXpnWUE4?=
 =?utf-8?B?dXVsTFdmckJvRDY0V2JmRURRL2I2QVFKMkduZW1LckFYRGlBRGY3Z25RZE1G?=
 =?utf-8?B?TEdiZjZ6VG1ZMm9WWk4wTjFpRUNEY25PRmRhK2J2blM3bHVKWWpja1lOa25T?=
 =?utf-8?B?U1lKR1lmS2I5bGxuQlV0ZUJ5dS9OQXZsOHlVdXJJL0dPZmNyUmZISExVVGJJ?=
 =?utf-8?Q?U8oxDr9emirDf0k8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: f49JD08caO5z0YvscOEzl1QXuH1LBDXfskO7xJhqTm3cke7E9+qN7ES4dxxPIt+ftWu1SLjFpa6JwExP48zfAVyyWPUsrA4vr9x3JNaUaeEKiFhg8pPbyMEHIP77EXztOXEZQDyFHSJB+PgmBD67hPrTpmXMiJbWkk2WfrJoY1K+AbdINF1i0RrLj4nWY0PFuIejYx3f0GSdzccfRSdhrovBcw8AKm//OtsstLW49mzBhQZ4RRJFEdWyf/J7XZmqLFyoacdhQOnlLPFO13vpbyG/PATv9Ub1ZnOwoZEex3ZYgepuaYbYTKgQSmkSCwVB2C09BIxkor2g5pLKSo8MmQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51f5ffdf-cba9-43da-d914-08df52161adb
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 14:51:40.2382
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lYQJkezjkiYIPyZRfpAWZhtprg9P+BOQ6qmMe4kWanFkAImXvKIh6UGuaVDIrvVvGo963G3E/U9PXaRWl/fjK/KTqdGTLHqJRUZ2qxPRh4g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB190939
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQmrDtnJuIFTDtnBlbCA8
Ympvcm5Aa2VybmVsLm9yZz4NCj4gU2VudDogVGh1cnNkYXksIERlY2VtYmVyIDMsIDIwMjYgMTA6
NTcgQU0NCj4gVG86IEthcmxzc29uLCBNYWdudXMgPG1hZ251cy5rYXJsc3NvbkBpbnRlbC5jb20+
OyBGaWphbGtvd3NraSwgTWFjaWVqDQo+IDxtYWNpZWouZmlqYWxrb3dza2lAaW50ZWwuY29tPjsg
TG9iYWtpbiwgQWxla3NhbmRlcg0KPiA8YWxla3NhbmRlci5sb2Jha2luQGludGVsLmNvbT47IEFs
ZXhlaSBTdGFyb3ZvaXRvdiA8YXN0QGtlcm5lbC5vcmc+Ow0KPiBEYW5pZWwgQm9ya21hbm4gPGRh
bmllbEBpb2dlYXJib3gubmV0PjsgSmVzcGVyIERhbmdhYXJkIEJyb3Vlcg0KPiA8aGF3a0BrZXJu
ZWwub3JnPjsgSm9obiBGYXN0YWJlbmQgPGpvaG4uZmFzdGFiZW5kQGdtYWlsLmNvbT47IEFuZHJp
aQ0KPiBOYWtyeWlrbyA8YW5kcmlpQGtlcm5lbC5vcmc+OyBFZHVhcmQgWmluZ2VybWFuIDxlZGR5
ejg3QGdtYWlsLmNvbT47DQo+IEt1bWFyIEthcnRpa2V5YSBEd2l2ZWRpIDxtZW14b3JAZ21haWwu
Y29tPjsgRGF2aWQgUy4gTWlsbGVyDQo+IDxkYXZlbUBkYXZlbWxvZnQubmV0PjsgRXJpYyBEdW1h
emV0IDxlZHVtYXpldEBrZXJuZWwub3JnPjsgSmFrdWINCj4gS2ljaW5za2kgPGt1YmFAa2VybmVs
Lm9yZz47IFBhb2xvIEFiZW5pIDxwYWJlbmlAcmVkaGF0LmNvbT47IFdpbGxlbSBkZQ0KPiBCcnVp
am4gPHdpbGxlbWJAZ29vZ2xlLmNvbT47IEFuZHJldyBMdW5uIDxhbmRyZXcrbmV0ZGV2QGx1bm4u
Y2g+Ow0KPiBOZ3V5ZW4sIEFudGhvbnkgTCA8YW50aG9ueS5sLm5ndXllbkBpbnRlbC5jb20+OyBL
aXRzemVsLCBQcnplbXlzbGF3DQo+IDxwcnplbXlzbGF3LmtpdHN6ZWxAaW50ZWwuY29tPjsgbmV0
ZGV2QHZnZXIua2VybmVsLm9yZzsNCj4gYnBmQHZnZXIua2VybmVsLm9yZw0KPiBDYzogQmrDtnJu
IFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz47IFNpbW9uIEhvcm1hbiA8aG9ybXNAa2VybmVsLm9y
Zz47DQo+IFN0YW5pc2xhdiBGb21pY2hldiA8c2RmQGZvbWljaGV2Lm1lPjsgTWFydGluIEthRmFp
IExhdQ0KPiA8bWFydGluLmxhdUBsaW51eC5kZXY+OyBTb25nIExpdSA8c29uZ0BrZXJuZWwub3Jn
PjsgWW9uZ2hvbmcgU29uZw0KPiA8eW9uZ2hvbmcuc29uZ0BsaW51eC5kZXY+OyBKaXJpIE9sc2Eg
PGpvbHNhQGtlcm5lbC5vcmc+OyBFbWlsIFRzYWxhcGF0aXMNCj4gPGVtaWxAZXRzYWxhcGF0aXMu
Y29tPjsgSWhvciBTb2xvZHJhaSA8aWhvci5zb2xvZHJhaUBsaW51eC5kZXY+OyBpbnRlbC0NCj4g
d2lyZWQtbGFuQGxpc3RzLm9zdW9zbC5vcmc7IENsw6ltZW50IExlY2lnbmUgPGNsZWNpZ25lQGdv
b2dsZS5jb20+Ow0KPiBNaWNoYWwgU3dpYXRrb3dza2kgPG1pY2hhbC5zd2lhdGtvd3NraUBsaW51
eC5pbnRlbC5jb20+OyBTcmlyYW0NCj4gWWFnbmFyYW1hbiA8c3JpcmFtLnlhZ25hcmFtYW5AZXJp
Y3Nzb24uY29tPjsgS3VydCBLYW56ZW5iYWNoDQo+IDxrdXJ0QGxpbnV0cm9uaXguZGU+DQo+IFN1
YmplY3Q6IFtQQVRDSCBuZXQgdjMgMy80XSBpbnRlbDogQ29weSB0aGUgZXhhY3QgbGVuZ3RoIG9m
IFhTayBwYWNrZXRzDQo+IHRvIHNrYnMNCj4gDQo+IGk0MGUsIGlnYiwgaWdjIGFuZCBpeGdiZSBj
b3B5IGFuIFhTayB6ZXJvLWNvcHkgcGFja2V0IHRoYXQgdGhlIFhEUA0KPiBwcm9ncmFtIHBhc3Nl
cyBpbnRvIGEgbmV3IHNrYiwgYW5kIHJvdW5kIHRoZSBsZW5ndGggb2YgdGhlIGNvcHkgdXAgdG8g
YQ0KPiBtdWx0aXBsZSBvZiA4IGJ5dGVzLiBUaGUgY29weSB0aGVuIHJlYWRzIHVwIHRvIDcgYnl0
ZXMgcGFzdCB0aGUgZW5kIG9mDQo+IHRoZSBkYXRhLiBXaGVuIHRoZSBkYXRhIGVuZHMgYXQgdGhl
IGVuZCBvZiB0aGUgbGFzdCBjaHVuayBvZiB0aGUgVU1FTSwNCj4gdGhlIHJlYWQgaGl0cyB0aGUg
Z3VhcmQgcGFnZSBhZnRlciB0aGUgVU1FTSBtYXBwaW5nIGFuZCBmYXVsdHMuDQo+IA0KPiBPbiBp
NDBlIHRoZSBkZXZpY2UgY2FuIGFscmVhZHkgZmlsbCBhIHNpbmdsZS1idWZmZXIgY2h1bmsgdG8g
aXRzIGVuZC4NCj4gVGhlIGxhc3QgcGF0Y2ggb2YgdGhpcyBzZXJpZXMgbGV0cyBtdWx0aS1idWZm
ZXIgcG9vbHMgYW5kDQo+IGJwZl94ZHBfYWRqdXN0X3RhaWwoKSByZWFjaCB0aGUgZW5kIG9mIGEg
Y2h1bmsgb24gYWxsIGZvdXIuDQo+IA0KPiBDb3B5IHRoZSBleGFjdCBsZW5ndGguDQo+IA0KPiBG
b3VuZCBieSBhbiBBSSBjb2RlIHJldmlldyBhZ2VudCBpbiByZXZpZXcgb2YgdGhpcyBzZXJpZXMu
IFJlcHJvZHVjZWQgb24NCj4gaWdiIGluIFFFTVUuIEFuIEFGX1hEUCBzb2NrZXQgaW4gemVybyBj
b3B5IHdpdGggNEsgY2h1bmtzIGFuZCBvbmx5IHRoZQ0KPiBsYXN0IGNodW5rIG9mIHRoZSBVTUVN
IGluIHRoZSBGSUxMIHJpbmcsIGFuZCBhbiBYRFAgcHJvZ3JhbSB0aGF0IGFkZHMgNA0KPiBieXRl
cyBvZiBtZXRhZGF0YSwgZ3Jvd3MgdGhlIHRhaWwgdG8gdGhlIGVuZCBvZiB0aGUgY2h1bmsgYW5k
IHBhc3NlcyB0aGUNCj4gcGFja2V0Og0KPiANCj4gICBCVUc6IHVuYWJsZSB0byBoYW5kbGUgcGFn
ZSBmYXVsdCBmb3IgYWRkcmVzczogZmZhMDAwMDAwMTA0ODAwMA0KPiAgIFJJUDogMDAxMDptZW1j
cHkrMHhjLzB4MzANCj4gICAgaWdiX2NsZWFuX3J4X2lycV96YysweDhhNy8weDE1MjANCj4gICAg
aWdiX3BvbGwrMHgxMDM5LzB4NGY1MA0KPiANCj4gV2l0aCB0aGlzIHBhdGNoIHRoZSBzYW1lIHRl
c3QgcGFzc2VzLg0KPiANCj4gRml4ZXM6IDZkYmEyOTUzN2MwZiAoImk0MGU6IHJlc3BlY3QgbWV0
YWRhdGEgb24gWFNLIFJ4IHRvIHNrYiIpDQo+IEZpeGVzOiBmMzIyYTYyMGJlNjkgKCJpeGdiZTog
cmVzcGVjdCBtZXRhZGF0YSBvbiBYU0sgUnggdG8gc2tiIikNCj4gRml4ZXM6IGY5ZTYxZDM2NWJh
ZiAoImlnYzogZG9uJ3QgcmVzZXJ2ZSBleGNlc3NpdmUgWERQX1BBQ0tFVF9IRUFEUk9PTQ0KPiBv
biBYU0sgUnggdG8gc2tiIikNCj4gRml4ZXM6IDJjNjE5NjAxM2Y4NCAoImlnYjogQWRkIEFGX1hE
UCB6ZXJvLWNvcHkgUnggc3VwcG9ydCIpDQo+IEFja2VkLWJ5OiBBbGV4YW5kZXIgTG9iYWtpbiA8
YWxla3NhbmRlci5sb2Jha2luQGludGVsLmNvbT4NCj4gU2lnbmVkLW9mZi1ieTogQmrDtnJuIFTD
tnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4NCj4gLS0tDQo+ICBkcml2ZXJzL25ldC9ldGhlcm5ldC9p
bnRlbC9pNDBlL2k0MGVfeHNrLmMgICB8IDMgKy0tDQo+ICBkcml2ZXJzL25ldC9ldGhlcm5ldC9p
bnRlbC9pZ2IvaWdiX3hzay5jICAgICB8IDMgKy0tDQo+ICBkcml2ZXJzL25ldC9ldGhlcm5ldC9p
bnRlbC9pZ2MvaWdjX21haW4uYyAgICB8IDMgKy0tDQo+ICBkcml2ZXJzL25ldC9ldGhlcm5ldC9p
bnRlbC9peGdiZS9peGdiZV94c2suYyB8IDMgKy0tDQo+ICA0IGZpbGVzIGNoYW5nZWQsIDQgaW5z
ZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25l
dC9ldGhlcm5ldC9pbnRlbC9pNDBlL2k0MGVfeHNrLmMNCj4gYi9kcml2ZXJzL25ldC9ldGhlcm5l
dC9pbnRlbC9pNDBlL2k0MGVfeHNrLmMNCj4gaW5kZXggNWY1ZjMzYjJhMDk3Li4wM2RkOTQ5YTE2
YjUgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2k0MGUvaTQwZV94
c2suYw0KPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pNDBlL2k0MGVfeHNrLmMN
Cj4gQEAgLTMwOCw4ICszMDgsNyBAQCBzdGF0aWMgc3RydWN0IHNrX2J1ZmYgKmk0MGVfY29uc3Ry
dWN0X3NrYl96YyhzdHJ1Y3QNCj4gaTQwZV9yaW5nICpyeF9yaW5nLA0KPiAgCWlmICh1bmxpa2Vs
eSghc2tiKSkNCj4gIAkJZ290byBvdXQ7DQo+IA0KPiAtCW1lbWNweShfX3NrYl9wdXQoc2tiLCB0
b3RhbHNpemUpLCB4ZHAtPmRhdGFfbWV0YSwNCj4gLQkgICAgICAgQUxJR04odG90YWxzaXplLCBz
aXplb2YobG9uZykpKTsNCj4gKwltZW1jcHkoX19za2JfcHV0KHNrYiwgdG90YWxzaXplKSwgeGRw
LT5kYXRhX21ldGEsIHRvdGFsc2l6ZSk7DQo+IA0KPiAgCWlmIChtZXRhc2l6ZSkgew0KPiAgCQlz
a2JfbWV0YWRhdGFfc2V0KHNrYiwgbWV0YXNpemUpOw0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9u
ZXQvZXRoZXJuZXQvaW50ZWwvaWdiL2lnYl94c2suYw0KPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0
L2ludGVsL2lnYi9pZ2JfeHNrLmMNCj4gaW5kZXggY2U0YTdiNThjYWQyLi5hYTAwYzM2ZmU2M2Yg
MTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYi9pZ2JfeHNrLmMN
Cj4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdiL2lnYl94c2suYw0KPiBAQCAt
MjgwLDggKzI4MCw3IEBAIHN0YXRpYyBzdHJ1Y3Qgc2tfYnVmZiAqaWdiX2NvbnN0cnVjdF9za2Jf
emMoc3RydWN0DQo+IGlnYl9yaW5nICpyeF9yaW5nLA0KPiAgCWlmICh0aW1lc3RhbXApDQo+ICAJ
CXNrYl9od3RzdGFtcHMoc2tiKS0+aHd0c3RhbXAgPSB0aW1lc3RhbXA7DQo+IA0KPiAtCW1lbWNw
eShfX3NrYl9wdXQoc2tiLCB0b3RhbHNpemUpLCB4ZHAtPmRhdGFfbWV0YSwNCj4gLQkgICAgICAg
QUxJR04odG90YWxzaXplLCBzaXplb2YobG9uZykpKTsNCj4gKwltZW1jcHkoX19za2JfcHV0KHNr
YiwgdG90YWxzaXplKSwgeGRwLT5kYXRhX21ldGEsIHRvdGFsc2l6ZSk7DQo+IA0KPiAgCWlmICht
ZXRhc2l6ZSkgew0KPiAgCQlza2JfbWV0YWRhdGFfc2V0KHNrYiwgbWV0YXNpemUpOw0KPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdjL2lnY19tYWluLmMNCj4gYi9k
cml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2MvaWdjX21haW4uYw0KPiBpbmRleCAxZmI1ZjNj
YmU5M2MuLmEzYjE1M2JiYjA4MSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQv
aW50ZWwvaWdjL2lnY19tYWluLmMNCj4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwv
aWdjL2lnY19tYWluLmMNCj4gQEAgLTI3NDksOCArMjc0OSw3IEBAIHN0YXRpYyBzdHJ1Y3Qgc2tf
YnVmZiAqaWdjX2NvbnN0cnVjdF9za2JfemMoc3RydWN0DQo+IGlnY19yaW5nICpyaW5nLA0KPiAg
CWlmICh1bmxpa2VseSghc2tiKSkNCj4gIAkJcmV0dXJuIE5VTEw7DQo+IA0KPiAtCW1lbWNweShf
X3NrYl9wdXQoc2tiLCB0b3RhbHNpemUpLCB4ZHAtPmRhdGFfbWV0YSwNCj4gLQkgICAgICAgQUxJ
R04odG90YWxzaXplLCBzaXplb2YobG9uZykpKTsNCj4gKwltZW1jcHkoX19za2JfcHV0KHNrYiwg
dG90YWxzaXplKSwgeGRwLT5kYXRhX21ldGEsIHRvdGFsc2l6ZSk7DQo+IA0KPiAgCWlmIChtZXRh
c2l6ZSkgew0KPiAgCQlza2JfbWV0YWRhdGFfc2V0KHNrYiwgbWV0YXNpemUpOw0KPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaXhnYmUvaXhnYmVfeHNrLmMNCj4gYi9k
cml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9peGdiZS9peGdiZV94c2suYw0KPiBpbmRleCA4OWY5
NmM0NjNmMDIuLjBkNTY0NjY5NTZjMSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJu
ZXQvaW50ZWwvaXhnYmUvaXhnYmVfeHNrLmMNCj4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQv
aW50ZWwvaXhnYmUvaXhnYmVfeHNrLmMNCj4gQEAgLTIyNCw4ICsyMjQsNyBAQCBzdGF0aWMgc3Ry
dWN0IHNrX2J1ZmYgKml4Z2JlX2NvbnN0cnVjdF9za2JfemMoc3RydWN0DQo+IGl4Z2JlX3Jpbmcg
KnJ4X3JpbmcsDQo+ICAJaWYgKHVubGlrZWx5KCFza2IpKQ0KPiAgCQlyZXR1cm4gTlVMTDsNCj4g
DQo+IC0JbWVtY3B5KF9fc2tiX3B1dChza2IsIHRvdGFsc2l6ZSksIHhkcC0+ZGF0YV9tZXRhLA0K
PiAtCSAgICAgICBBTElHTih0b3RhbHNpemUsIHNpemVvZihsb25nKSkpOw0KPiArCW1lbWNweShf
X3NrYl9wdXQoc2tiLCB0b3RhbHNpemUpLCB4ZHAtPmRhdGFfbWV0YSwgdG90YWxzaXplKTsNCj4g
DQo+ICAJaWYgKG1ldGFzaXplKSB7DQo+ICAJCXNrYl9tZXRhZGF0YV9zZXQoc2tiLCBtZXRhc2l6
ZSk7DQo+IC0tDQo+IDIuNTMuMS1NZXRhDQoNClJldmlld2VkLWJ5OiBBbGVrc2FuZHIgTG9rdGlv
bm92IDxhbGVrc2FuZHIubG9rdGlvbm92QGludGVsLmNvbT4NCg==
