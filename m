Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796902506;
	b=hO0j7Ru1elSfOJVc6m5cI1jXetc49b22luCsKUW1cRMe1GDaFnAiUSIr97I6ZN6Uogcf
	 c3H4f7wpG7uTH4lbq0u5A9pPUS24Rr3ogvrhQVcQtQdRd8ARkiZadVVNG1dRsI/3KpRCH
	 UfCvhaWKNDp4iGPbncUmlVP8ClJ/lktKX00Ylph3KPYiaYVLJHuIxYFICM1xt1eKCZbXJ
	 obPx+vGcw1b4Y6XtzGYLywCkXkk79024N+z2Efg73uJOylqtv3AzNW8PZ3a0jgcIVdhM8
	 INzgmMDzLuZDvmi9jgh52sLoJENORzVAnSLfYXo/Ng7OudTJ4JjJIa5HVDdJiUu2X0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902506;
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
	bh=HmgQOQP+DCC+6S8ZzVg4o+Kg/eRnAEYVQd7weF9jq1M=;
	b=tA3f+Hm+IyBiEX/h6Ysclp6Nt0k5IZydxL3qj3g6S7OrMabiT3jqkHcgu/AE04CdtfcE
	 Ip7JG8rv+6qTurNLdbK/+m6FQC4txhOLWDwXENbjb9z8MYOSD+i2SEQwOGWyzTMZLi9XD
	 Oa6PrEaCrERaC6xcP/8F6BxQGCUCdhqJXsGBVUGZXvQLeijWqvWspcOKucqsKuACNSkdh
	 OV2t5o2H3P7hRHVIQxBkBTWCfmlih2Rf5yzmgyeTI54pTMt1xvWIeMoM/ErMwu03rPBRU
	 iRbgA5BiKj3ADa3R7D3yrPUWLD00OWw2+1HJuZt/pxyQPeLyk4ea0pd7TOd8JXyuSfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=loWKzlmp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5DE606A31D;
	Thu, 10 Dec 2026 11:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA5DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=loWKzlmp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796902505; x=1828438505;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/RxoVX+SsMzS4OumieyQbVzLRPjnwaaUDY2qurgH/8Q=;
  b=loWKzlmpr+muzS+Uj2CK1d1ana244dx8aE1BmYDqdVXjDC7OWRpO3Etu
   745GR6GL3phuLO8h4d+y0tUKXf9vUVZe/S+jvWyUoR6m8IRcoJmlEVrJs
   HG+bIa3DarwM6nLbYXSJ+7HnO2wbLEgeAK9pl0csVaQuTk1DEhAnP/3ma
   tqgr8HSsuATXgHlaZufBblDptM6dpfkzUDpvJLGUZZzWVYE3goo8oEbYW
   Kthh75AvobPMH9Ls/kbwOB+jJ7rpZGpI6/9EAqKQXuz3ld+OWx2r1dajj
   v0K1Oh4ocD492Ecp1RIFq6otGwyEouMe84azy2QLQnaR+fv30OP9JLaXT
   g==;
X-CSE-ConnectionGUID: Ddy/wHwQR/u5TCSci4U5lw==
X-CSE-MsgGUID: dCVxjkzzQ1CFsgP21sT6uA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="652634"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="652634"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:35:04 -0800
X-CSE-ConnectionGUID: edgqMVEuRxW6elYwDvXfxg==
X-CSE-MsgGUID: JSFIP0opTRGfgeiujGZFdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7049084"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:35:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:35:03 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 03:35:03 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.46) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:35:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LveLufevBqxWCxdb7CF0NPa0UFKPPflTl9V95poU/SmM7Gxz+e1AnaoHCzLn5VogTtJsIRkWVxPMpT0kiNgTlCnQohyRcIGO/O86BcQQAwp4EWcGAA44jZgz1PPK2noLHLbLd/auVlUwsgz91nwoSgmq5mDO5XrZ/3xoIiCgrJwzJzVFNlH9QX8Th//YkLwEgyLv3A883fw2Od1cFEM+sl8f2vIxmDR7wFwyIScAlqepE+b/xzHH+wXDY+soYa7IhEXFVX/FMekNhHXviCvrBz7+QVAkzpeAXhhdd77pOuEIT44D0X5l+ltRQuY96p7TpHcippkmL4hqkadVecrxAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HmgQOQP+DCC+6S8ZzVg4o+Kg/eRnAEYVQd7weF9jq1M=;
 b=GtdxEQg7wzw+Zy8hxEyzO0FfOjMOdK3YlzmF/VepnG2iU8yWiLTKPCrXA8csjFybBZs8DKZ4o2oJUiB+DqDr/MSdsdn3v2kxzjl3o74mYuqUp/QENeiGwYE5KwPt4aS6weT85uYLhZLV5nWr7IDy6dK4LMflSGPCm2PqLzEOuVy2nBcVbF+s7QAaZnLfDs2HwFp95rc45zEmVcYUAlWfp91mu6J/wfavNELOpikVk7bI0gofgbM4rOz79Lv4uuonLQGQd+uPTSoxk8fdmfEIjM7BBeC5D5DyJTi64aackfI7PGm+vpBAOjPldu4jkMWz5s0tsR7rvXjTLcrh5vDFnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by SJ2PR11MB8422.namprd11.prod.outlook.com
 (2603:10b6:a03:542::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:34:55 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 11:34:55 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Matteo Croce <technoboy85@gmail.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Alexei
 Starovoitov" <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper
 Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>, "Nemo D'ACREMONT"
	<nemo.dacremont@dacremont.xyz>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net-next v5 5/6] e1000e: add XDP support
Thread-Topic: [PATCH net-next v5 5/6] e1000e: add XDP support
Thread-Index: AQHdhpT+yNf9/xudkkCHYJVR0uAGprdWJ5Nw
Date: Thu, 10 Dec 2026 11:34:55 +0000
Message-ID: <CH3PR11MB566895D02CBE198E439043FF8BE5542@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-6-technoboy85@gmail.com>
In-Reply-To: <20261204204400.87468-6-technoboy85@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|SJ2PR11MB8422:EE_
x-ms-office365-filtering-correlation-id: 3d8de7d2-fb42-4904-f5e1-08df56b19cf1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261009223027099003|921020|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261022113327099003|261026121527099003|261021130227099003|261022075727099003|261026130827099003|261021135927099003|261022105027099003|261022115727099003|38070700021|261026140227099003|10067099003;
x-microsoft-antispam-message-info: QOTPA9KCvBwSk3sggN533bF/NifTvQaUdIZVuL3oHdJsH+fCGO9a4eVN6ILTpCVaUdFG1N5vt50qC+AMsJrzatkVdkLnu9Q5ku3kjZ7C3RZXb5w8pr64hxN0oSSQlUkmoe3ZNnJUtz79i+e7XEfO9fIykP8m7g9/IZvUCX7MMMZLYoX+deCScuLkaRhtFxU5Th4GvUaG/xu92EWGwQO9LGIUZlfzUqsgnoPgEY307cJo2vzXxqC0NBA6Kd/wm0zaZSFfIuJL1CSOKEHWYl4S0ii4Us679M1DRyhfqJpcNOwf4IV/ehPc5vbEx4XCDiztwDqZUQ6x30PY3cWKwpQWqnrL7S8u9giYdBfc2ZlrK0KH0bKJ0BOPpVD+bizbs0twUjdOjLnUqh1FI8BlOJLI2Cm9EcecQRBwWQ6Pzgv8T5IUVEtyb+Phz7LakALC+KWO1A9bTNr0p5Z71lKaQ2Bn4oOZcE+D0JIys8A5sYoNGJySHDwziLmP9RPzdSOEdCXUaLJoHE+NDBDXoA0zjQSFPAcC+5Ka7VPAEbL5okrHOBEupC1EE439R3X8zvHNqWWCN0Na+qpFDreXB0dunQi2JsF5GDuj6MXXAWDJAih6388LboxK98VTzI7zydUhrml4MHK+siNt4EPG7YMI9X59YLyDr6xD8DKe6AcjpAO1LjDmQn5G0eAJWaJ/Z5ijF69LP8D2gh3iDKLDSQqzmgMjj8XmMd+gA7jPqyRTnedrKYm7qtspoiOyKYcx9Vz2DCRT
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261022113327099003)(261026121527099003)(261021130227099003)(261022075727099003)(261026130827099003)(261021135927099003)(261022105027099003)(261022115727099003)(38070700021)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eieNpbdLSuVDdKdHyxPz+rR1RxApT0M0A0DiErs2lCoMALx+OBnJI6h46n7j?=
 =?us-ascii?Q?Ing7OKU0DtBBwAri5pTwKmBR0yioFq05qWJemjKZWPmMsjvQdOmpmni87YPJ?=
 =?us-ascii?Q?Ur43kkdHCypXRSAD2m6uZYTjO6YAJGRKuL09eNaaC7oaKmRdNrwf7et5tQbf?=
 =?us-ascii?Q?NCNTS7fB4UVkAX27CAkVbIJqhaQxmThVxDPYkNP89f4hFcE57OZpUnZMNGrB?=
 =?us-ascii?Q?wXIW/W3AwrH4MfVW8wx5bsc7m2hpCQbxVAoh4sEfj2nhMtHi7P7Uk8EOM+mA?=
 =?us-ascii?Q?qoldRuYWw+YauNJXLB56LLMttTjYB4OxhLEEDAPFHG8GIRe5gURwYhU4EY5g?=
 =?us-ascii?Q?t2oz92mShCktXWQt7dwOdIhCbYB0CKkLcwvYXANu4pMNSOZUGEQEGxC6AbT3?=
 =?us-ascii?Q?GYs80ZA1OcYEj82ElRNfoKQOWZ9l5a6pqImGhFo7vLfiNecNhOi4eYKaX1CX?=
 =?us-ascii?Q?+24o6vRP/OuwzLeNcxszwmD6nQLgiusqcnhZtQ2ailAbK4Ra/hXwRjNbH1X9?=
 =?us-ascii?Q?0vp1BzoDVWAiZyoTKt+GbCAH0hEjiwGYnRfucfmhR6s8vNrO4T0Xj4slBhxS?=
 =?us-ascii?Q?HaE/XP8uI8yn8vUEJ1ZRpuRugrEwnwz5TtJXvZLk1QYcPmHpAJ7FnQxop8pR?=
 =?us-ascii?Q?+YK/71PSfUN7DiFuSxktkL9wLM1pXeplvELEociTmPsHtL9TEl9fP/e+xzth?=
 =?us-ascii?Q?NBKuX+Qq0QS3RWa/OnEghI1OKqsLkr2gSedCAbVDJpTK6DHeVAl2lW8fY8Hv?=
 =?us-ascii?Q?1Bc0lENwVP75YuvvhJ7wvcM+BKjHviiV+6CCv8f+v8wEgKFeaVMMoK+vdNOD?=
 =?us-ascii?Q?NnaGETeQ/r9FPBFcsDeC4O/9vLRQNaeeB+dhtAmcdlz64JdXOYNKEm7U4kEj?=
 =?us-ascii?Q?BhvNrE1CEiCGLTA+4n0uGHJouFVm4BMqmfaFuyz94toqL2SRi1Y89DGnIoT7?=
 =?us-ascii?Q?hKeifi6Vm3IvxtvhWEfKqA8lp8BVP73VQbHaKdFp5gQ1QYlstOg1BDRQicj9?=
 =?us-ascii?Q?5xXzxhekyRkfSsNKjcYmg72M9tg+ycJ6K3XabPq452YH9k1mhuyjYkV3tBvs?=
 =?us-ascii?Q?+iGNgATSTzj4yaOLoTUCrrTSM7/Y/JG35loGoUInOmxKr70JzGni41IStBoM?=
 =?us-ascii?Q?KwYHvr7qmB9+W4rNtfpGunIvw7nZ97gyQt+1BEmTnY2FZjUUKkGVSGvs1cvz?=
 =?us-ascii?Q?VxluxrhUN7j/JxH2rID7/heOykqf3r8gpbfj4wUSB/tatkcv/8s0vSD2lVoZ?=
 =?us-ascii?Q?FEcrN+pUEW8gxHBRCh6gmuXBpI2lDoeQgAW4lxoHYh0kFJSk/fK+wKsEKut5?=
 =?us-ascii?Q?U31/aEzAbhV46XWICTDTzzMtNbKsNsS6oaJaJm1jaVSALEVQRqlC8aLNZA3i?=
 =?us-ascii?Q?MaVOCMmR2wTNWBm9ct1kgwI5UOam4/P6m/Sf/4mxSlcMV+t8RXrcU7HqZupV?=
 =?us-ascii?Q?J6J2EyC5GnwdftSHnCJgCDn8dj+QpcOGXiPQY8CUqul0m7rcESf1rnHVclv8?=
 =?us-ascii?Q?WFfHqnyoJixkuzKorFaNAX8DIDY+z/JsBfBSdaz9EgncSRwfaNT/YX8re6aQ?=
 =?us-ascii?Q?AkAgAtQsFy/h5p5mqmafTL7qiXHDL8EbghiHIrluKjPKWTxPHOkl9hRzvyoB?=
 =?us-ascii?Q?CVbyorL/Xq6aMqeQAWtNqQBV7Vv716KfrZnjhTbIC+OM/kadDxTKeTNP/bvD?=
 =?us-ascii?Q?qlg6Lz2TvvqHQ9B/erptCrxTEn6aBjGyt85dD4qfbTmN2cP0LZe3XoD6vK8V?=
 =?us-ascii?Q?OKdDg2H+ek/mX3QnzDmx+rsIJ/Qvv0k=3D?=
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
X-Exchange-RoutingPolicyChecked: k1/K5uJpnSqR3Db0NawSYSMzXrB3AKyBOsAiqlGLsz/tIOnDeBoUkeJzOwX70zhsLOd+bBtJw4XwLQsVXky/sroO35sEgvr43sKYyh0DZbG9YSacgz/6T46r/Dqoc/Vd3hTkHJ0FmW+Hx9xuUAPQoZzhw7g3Db/azk4YHB3i/+PqmCfR1rXsXf0DQAayoxMsT+ZBrpSezvwU5XmrST+LTXJdzv5TSB/zKb+Q1j7Pb4cYBWV5DJFktVi+2/Y4cEU1Acuop5PkytRR7V/kbw6/QmL+3P2VmeUz0gavL+eynYjQery1cYL2occQiYikn9rwoDI/AlzzXZtLfUrs+uTkOQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d8de7d2-fb42-4904-f5e1-08df56b19cf1
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 11:34:55.1889
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PhKODtpi4SrR9JCF1pdhg9U0dq8lP2686jGyo5eA/p1cos2Eu0vetOti1vDha2s3gwo9TgbGykQ/X9bfogjRe7x64IMLqNK+XK4LNAEN6uw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8422
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Matteo Croce <technoboy85@gmail.com>
> Sent: Monday, December 7, 2026 10:50 PM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> David S. Miller <davem@davemloft.net>; Eric Dumazet
> <edumazet@google.com>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
> <pabeni@redhat.com>; Alexei Starovoitov <ast@kernel.org>; Daniel
> Borkmann <daniel@iogearbox.net>; Jesper Dangaard Brouer
> <hawk@kernel.org>; John Fastabend <john.fastabend@gmail.com>; Mohsin
> Bashir <mohsin.bashr@gmail.com>; Nemo D'ACREMONT
> <nemo.dacremont@dacremont.xyz>
> Cc: netdev@vger.kernel.org; bpf@vger.kernel.org; intel-wired-
> lan@lists.osuosl.org; linux-kernel@vger.kernel.org
> Subject: [PATCH net-next v5 5/6] e1000e: add XDP support
>=20
> Add support for XDP programs, with the XDP_PASS, XDP_DROP, XDP_ABORTED,
> XDP_TX and XDP_REDIRECT actions, including frames spanning multiple
> buffers.
>=20
> The XDP program runs on the xdp_buff built by the Rx routine. When an
> XDP program is attached or detached, the interface is reset, so that the
> Rx buffers are reallocated with the headroom needed by XDP and mapped
> bidirectionally.
>=20
> As the hardware is always programmed for 2 KB buffers, with jumbo frames
> enabled a frame can span multiple buffers, so XDP programs without frags
> support are only allowed with an MTU up to 1500.
>=20
> The device has a single Tx queue, which is shared with the regular
> transmit path: XDP_TX frames are placed on it with the Tx queue lock
> held, and the tail is updated once at the end of the NAPI poll. The
> buffers are already mapped by the page_pool, and are returned to it on
> Tx completion, which is skipped for XDP frames when polling with a zero
> budget, as page_pool APIs can't be used from netpoll.
>=20
> Signed-off-by: Matteo Croce <technoboy85@gmail.com>
> ---
>  drivers/net/ethernet/intel/e1000e/e1000.h  |   9 +
>  drivers/net/ethernet/intel/e1000e/netdev.c | 315 ++++++++++++++++++++-
>  2 files changed, 319 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h
> b/drivers/net/ethernet/intel/e1000e/e1000.h
> index 41c96edf1a9c..b11b0bb38d5e 100644
> --- a/drivers/net/ethernet/intel/e1000e/e1000.h
> +++ b/drivers/net/ethernet/intel/e1000e/e1000.h
> @@ -126,18 +126,26 @@ enum e1000_boards {
>  	board_pch_ptp
>  };
>=20

...

>  static const struct net_device_ops e1000e_netdev_ops =3D {
>  	.ndo_open		=3D e1000e_open,
>  	.ndo_stop		=3D e1000e_close,
> @@ -6593,6 +6893,7 @@ static const struct net_device_ops
> e1000e_netdev_ops =3D {
>  	.ndo_poll_controller	=3D e1000_netpoll,
>  #endif
>  	.ndo_set_features	=3D e1000_set_features,
> +	.ndo_bpf		=3D e1000_xdp,
>  	.ndo_fix_features	=3D e1000_fix_features,
>  	.ndo_features_check	=3D passthru_features_check,
>  	.ndo_hwtstamp_get	=3D e1000e_hwtstamp_get,
> @@ -6808,6 +7109,10 @@ static int e1000_probe(struct pci_dev *pdev,
> const struct pci_device_id *ent)
>  	netdev->features |=3D NETIF_F_HIGHDMA;
>  	netdev->vlan_features |=3D NETIF_F_HIGHDMA;
>=20
> +	xdp_set_features_flag(netdev, NETDEV_XDP_ACT_BASIC |
> +			      NETDEV_XDP_ACT_REDIRECT |
> +			      NETDEV_XDP_ACT_RX_SG);
> +
Is NETDEV_XDP_ACT_TX is missing?

>  	/* MTU range: 68 - max_hw_frame_size */
>  	netdev->min_mtu =3D ETH_MIN_MTU;
>  	netdev->max_mtu =3D adapter->max_hw_frame_size -
> --
> 2.56.1

