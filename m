Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057824;
	b=m2SSKUGCBGA1LqV3rPtoELNDRFuE+x2Op2qY/9lxlGNH0PRgQGgVdOZCQTf4gd4Ec2oE
	 Eeuk2gczkUQBIAK8cUtHy8DOP9GzVlA9VmCOfCDbkpqc4hf+wjjKWqJtFMtjJUYuA/g/p
	 laGBPS/2jUY7YnGHezkFr8dYEjQOn9QR5MV//zgpca45Ku5XIN17Py4hfk88wPlq9+UFL
	 sKwZHzf7tLYva5H6JJyKenjlw66FRYz0gpXBEy/JNUAbLkm29HwrOjVni+4SNnbu8TZoC
	 IEM1SqekcGZsuoafcVQkL8QgHgZme4w98LS7fG3EylPiZmJP+WgeHzqxt1eFanzFDuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057824;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=gDgVkPg76Pr3HRlBzBivnUEa3I7RUy6Kky8dHLZEnso=;
	b=AU6tbVI6KgSv0OSq+/ekbFNnrHHh0B2oxsBFc8ptuSX68Lprd4+ihX0PPCZWjWLuLdHW
	 B4ISyzi+8SlQMZuvfFgsQY/tqRtc6Sye5cCupqfGiCvDrbYiMMM0MzF1aCW8xl04undxM
	 cOgbSqknLhYajE60s1Aai1+2entf5cWPV60cx2NZUT7D0ZK+PygX/cnXl2pTTe6y/Brrn
	 60CqAZsAGhEjzJ0SLcNdHCTgssAEzh4VvFDEpo4OP4pd3MfLx2ofYErfHGuYQjrEcFy5Y
	 GVGTMWIx6zl8HrgpabV5idMcS39dlEQh2UZFLlCrqQn2JJLJ8KK0YV8YelEKcdoti6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="hMa4/u4Y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B21E606A320;
	Mon, 30 Nov 2026 16:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B21E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hMa4/u4Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796057824; x=1827593824;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=gDgVkPg76Pr3HRlBzBivnUEa3I7RUy6Kky8dHLZEnso=;
  b=hMa4/u4YCGQlkqfAJZgvTmvRnQTpru21YHlc0xhhs2I2q9ibMsjm6Mj3
   SKZ+E6TFCySZy8Mv0T2cGhJ8H+X+LU2r/Aw68pvxLVG960Pc391jXbTaQ
   OZQ/Qxf0nRcLkbeCwF7ZG6vA3h/0bFGESfJgvtkCRCI7trNu5KqmIQFU9
   J36xyDKNMXaBofRR4lBXG9gsJD8HmZQv52HHyRBVNnvjukZVjcCZyJnJh
   xY/4w6pzmxBzEHmmMdA0/+m6EgdCuC2GI6L67v4hHRaK+FhEEtSqh0zRw
   EipPCoiPsw7GG/LhDczsws/qMBUqGYhtXQPfnmjdMajQwCABZUNF4z3PO
   w==;
X-CSE-ConnectionGUID: vcqDoN4FSSOGOGHf7kAzMg==
X-CSE-MsgGUID: Fp6/Ohx2Q2eec70vGQO+kw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4788419"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4788419"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:57:03 -0800
X-CSE-ConnectionGUID: 4TjkB9KRQ/Kbvr6wxMIS9A==
X-CSE-MsgGUID: G6ClTGCWRSW+9l4E00rn1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13313419"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:57:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:57:02 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:57:02 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.1) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:57:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LDRhauSOesgbaM1yeB8TLii/vkn1JjRkJ07vuLOW/J1u+dir+MwK6ob/52cVh9enuVbpBttS3+l88KqJ6AE1FLBRC0Yp6tyj3raYTKMTcIesobs45kaSVQP4yOqpqOjn06zpJ4C0nTxsjKWcZ+oZcNZAuHWPwKfJXrTqm8seuaV4zoklLi4BWynVszVFraIEwnPKsgTtc3e/r1ZUZhK/sC8gCWy4wE7qYE7r7uIdCahmSeO6hOmwiPYTsqdNkhub7IcSjPof5JZQiDEY7YjAEt4eVkJrvLnHPo4r6nk6UaHBllQf9etJ6azdRcZyedVeZT8nev+T7mLw5w2YkgaIPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gDgVkPg76Pr3HRlBzBivnUEa3I7RUy6Kky8dHLZEnso=;
 b=KLpgxrCefS6GH1HCb249maSXRjyLea0i2k0aYhZVBcBCjEdX7y/1/+3sStEOBu+z6p2ssy8A6k3/XXKnhKSP8eFz5rc/lSY5uCsJAz6vEVBKPL21k7c0U3ffYgqJBITogwiUpYeWKcLyVCm9dFrGePcmoLfyAnTmioFytoutX1kZaSwf/j07YrQUPGey5cEhHwqHtsRsFzgdmTY3qn4xftV9obsHd80jkbJhC6gUeTVB/lQfHts/aWy89jPb5BGSKDWnpF95C8VDHccX+wjmyvx863UNbwZ7TWRKKpa8/FwlRmLK3+rPJ8JWvLLNarAfZMBseETSgFoKg9sztDzAYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by BL3PR11MB6314.namprd11.prod.outlook.com (2603:10b6:208:3b1::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:56:45 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:56:44 +0000
Message-ID: <d260c8da-e0b4-438a-b77c-d3f2c0e01e3c@intel.com>
Date: Mon, 30 Nov 2026 17:54:14 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 2/4] xdp: Size zero-copy skbs from the data, not
 the frame size
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
CC: Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko
	<andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
	<netdev@vger.kernel.org>, <bpf@vger.kernel.org>, Simon Horman
	<horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
	<martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
	<yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
	<emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Tony Nguyen
	<anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	<intel-wired-lan@lists.osuosl.org>, =?UTF-8?Q?Cl=C3=A9ment_Lecigne?=
	<clecigne@google.com>
References: <20261130123737.125432-1-bjorn@kernel.org>
 <20261130123737.125432-3-bjorn@kernel.org>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261130123737.125432-3-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::13) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|BL3PR11MB6314:EE_
X-MS-Office365-Filtering-Correlation-Id: 34b0a3a0-69c7-4a18-4658-08df4f02e9ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026135527099003|261102123227099003|261026140227099003|261026130827099003|261021135927099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: nxevN6E7ylb0bpgard4R9Cyas820IXWaH946GjOG9HjLzd+acKDDefcf9QUt5aWo6CQKAQ3jVmHWSumyzqy5lywKhJTsastbJP2geyz3MsyOJ8QdPsEO+dhljIg9KrwFVBLF/XQUqbl+1hTe0/HKMQthPqANVPUoreXsTT/q8dOViKK/zM+uWs6eButixnUumXxMBlWSRbEw0NoWgUWS0MNGSvYlxPQ98CLdMWO93rK6G8eOjXal5v7FEtnU3qPBCqFPWc7yAFodn31DqTgnaE8jq1rA41dX/t2Egzwdtm+mkNlei35LovhYBPoJfJRW12SKzA+3RUy0jeZ2naqBx2EcMZMAtmRT28wWBexSgiX913SpHZC6rwAypcHSz6NMuCRaOnr+V2w1QxCVYJwRKxy0EjoGtT5Gas5/2P5zbZ+OlpUk1GNlHbsT1Xdc7/T2A8YfKnlkwn1Fy5Lrm6+E29p5SpJh0qvJJxawWymTVmahDciUcYTDqcunUaRUysC6YmY4oGKZsWMIKZx11rvw+d3R3O+DNCJSoSfrOwmS00bCEuVXekVLuwspV7ju8rMF8S52xPjZOVmPlUCfGxFdbwfyAYfYcbRSL7lwwbjvXT1ZaUTxiUwopfitnfYNh4yI
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB8718.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026135527099003)(261102123227099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dVpudjJwMUY4a2ZaS3FJSWZYQ3ZqejZ0aU5qdzMwQ0Q5d28rMEVCVDdjemNs?=
 =?utf-8?B?eHZ5R3k4THV5Tng2RXo4QmRRYWZaM0lpU3NSTWd6ZWRHMm43MTBzdUZkejVs?=
 =?utf-8?B?TzRkWWI5VnJoQlJxRGRNc2l4OXo5cVQ3Y3h3TE0rdSsvNkFxcTNENUZoVDhW?=
 =?utf-8?B?ZW84MER3a3BIdUZmNnZxbXlZN1Jkc0xSTncrSkdWTStiK1c5TkY4Zm5oUk1G?=
 =?utf-8?B?QXl2Tm4zaGVEVk5GWThGUFFTMG90Rmd0eFVSY2VONzlIZlA0YUIxTjZkV0h5?=
 =?utf-8?B?NWtyRWxGejhBSkVvVDlNMGZFVVZKaUpwWVRDZHV6U1Q1K01sSTNSdGgyL0lm?=
 =?utf-8?B?cXRidGVKL2MwZmZIQllLSnUrWjFOTmZmSGNhMll1V1p3U2JpOXZzWlZCS2s2?=
 =?utf-8?B?Q1JWUlVmRDY3YjlWVWFBTHo5MVhwNW45d08rUFNzczZiZTk3WWwzWXFoK1NT?=
 =?utf-8?B?c0RBQ1FQMkN6MnBIejFhdEk1MmVNUHlVb0RUTlRCckdVRlMrK2wwYzRGZjRT?=
 =?utf-8?B?VDl6STRCMisxWVpwaWVuQW8rUndTT0tieDhmSnZES2owUm9DWVB4S3l4c1Zs?=
 =?utf-8?B?THp2KzcyVUhrRFhUNFg1WkdpVGlpc3lFZlRnQ2dUWXp6K2N5b28zakhqNGZh?=
 =?utf-8?B?c2NiMkdCOHh4UjFlMzEybkpKUC9HbXZWcnd4WlpKNUtLQ2Q2Zi85OTFZa0x5?=
 =?utf-8?B?MlJlZTRxanlnQzNWRjMwYm8rMTNicEZhK0VmQXV0c3dRSXZwNXB4QnVUSmpC?=
 =?utf-8?B?MWdvVFJIUkwzc0ZkcEhIYXh1K3VnYngxMmtTYSszU1dhdWlGWXBzZStCSWFn?=
 =?utf-8?B?MWJBL2tnaVdsT1JCQ0RnVjdod2xxOUpTbXUra050Qit3a21zQVpUWGRGSUpq?=
 =?utf-8?B?QzgvUHFxYmdKN0lxdG5rZk1lZkJOSkJpL2RLZU0zbVhIbUNEU1BMdGMyeGJY?=
 =?utf-8?B?M0cxSU1razM2eDNZdjg5ZE9SSDBQM2REb3dxcnEveElpVlB1MzdxUXQwWXU4?=
 =?utf-8?B?R3lxWXZWWUgrTU55ZVZFT2ljU01OWXJQSi85NU5ITk9FYkZsamVBSmhicXFv?=
 =?utf-8?B?VFpWNzVTUkZqTmFZeXRqTy9IRXlybzZxNkFGeE01ZlUwaWhlelFSbmVCWmo1?=
 =?utf-8?B?TGljSzRvOThJOGo1TlR6Z1JZcWVKN0cxM29mSVI1Rkpia25Sb2VjWVJZM2Va?=
 =?utf-8?B?QXovc3pHbEp5TUhyMktaWHgyWWRMWUhnY0MzSitjbThjSjJadFhhOGVaenJ1?=
 =?utf-8?B?WEt5WGVwRHJHZW41Slp5QnlpSFFGUFZ6ZHRLeHZGaWV4VEU1Tm14aVhXLzh1?=
 =?utf-8?B?ZUUydTJIZS9zcjNxeE9EZ0RqZXZxZTlFeWNCSmhiSW82S1ZZSFNyYTlXSW5x?=
 =?utf-8?B?ejN2STF3THpQZWh2d29MU1RxQ0EwajVJVmFGSEo4QXk4eDhIT1JJM1RGcFJS?=
 =?utf-8?B?YVh2QWRJOGR1SXpnSHJ3Tlc1dlJvSmE3NER3RXdnSEtIUmJ3QjNKV3RxY0F2?=
 =?utf-8?B?NDFiMlRtUGpqc3RSRjNCaVN5RW1TYXcwZ2RhaHJRNFNVR2FsN2Ixb0VwZEJl?=
 =?utf-8?B?ckJmUmwxTVBWTnh3TjhRbzcxaVRUdEFLZFE2NThwOEFUSjVWcWluN0Y3ajZr?=
 =?utf-8?B?Y3d1STlnUitrRWRwVXVnd3lCa24xYkUrZzU1YVZ6eUgva1VtbGxwc2o1bHJQ?=
 =?utf-8?B?VW1oSWxHOEo0MUJ6em9qSVFVQ2c2dDZPdUZUSHErUksvM3RwTTExTDZyT3pH?=
 =?utf-8?B?cnVxRmtLVXpqNzVBTTZsbDAxNzdwYlkwU2hFRWNNR012emM4enRJR2pJWjRE?=
 =?utf-8?B?ODRYdGRYNzhMQ0lWUlJzK1dQYzBPTkpwQ0RPUTFFYzA5WjBNRUxweWR6MjVT?=
 =?utf-8?B?RkdsRllSdVkzQmE1VUkrbUtjd3dkSEZ4aGFzLzh1di92MHZEclcwNS9kOHVj?=
 =?utf-8?B?NVhmWHFyR2NKOW55WU13T3dsNytoV3pycUtidWtXM2pkRk5NUnBYNWdRMkFj?=
 =?utf-8?B?RXpxa1pXR0YwMmdKZ0gzRTh4TkZON2lKdTh6cEZKbGFIZzUrODNxeXM0ekUz?=
 =?utf-8?B?NGdvbnZabFZ1dDh3WVFURGgvMkt3S2plRXlLeGtEUThocDIzMUhKUVIvUUEz?=
 =?utf-8?B?UXd1ckJSVk0vUDJIQ3ltYW9pYXQ2MGdsb1UrZGluNG9ET1A3bHRDd3BlMUwr?=
 =?utf-8?B?MkdZYWg2NVZtVHVsdm93aWM2OGpXMTFlZnFRanpDb2Y0RFNZNWFqT0tlUnJ6?=
 =?utf-8?B?Y2tsNmxBSDh1cWNQaE8waDNmQTFySmllTVJSQXNnYUxXenpaZm9HS0IwTThi?=
 =?utf-8?B?bnBrVWZRNDM2VXlkajRteXQ5R0hJbFhGVUdBWUxINmIwWVRxeUVJSWlaNHJX?=
 =?utf-8?Q?SazpjWwl3UImeNrc=3D?=
X-Exchange-RoutingPolicyChecked: R6k0v8Vb+WomPKyWIMZdd/Wy6LKwzG06fxFJZu4B/T22DGJ91xWP+ljF06OpOQQfdry6OURWMEgKZKpeZr/RhB55RvqOFT8pCJ0pG4Xjmx5Gu3lOw9WzW176AZ8dr6o84MsVrLdt+HjnDup311lIeBpIl0qzqURTzOWZVS0R0lcGg90MpIX4gF5VmPgqxSrlfhGkicAnT+d09lut4OQDeTaTa6lbdZvMgJRhrwf90EZiHSAhsE9FYTt6259K21Dr7pG1Ku018ystQ5PQHalARHhxpgusqr4iMj19NEmJHIJyqUs69gMwBu127dVmVQdCohg4/tH8RePDAHOnBvlSKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 34b0a3a0-69c7-4a18-4658-08df4f02e9ab
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:56:44.2119
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ku7I6f5Hqea/A40HVKF4g6ZXMxTla689MWp3SncCLFWuVaPiVcIA8BHS1DQptBfjaIg/bRCSId2+rUCEMz4XaMUui9aZ610E7npmPz8yLdE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6314
X-OriginatorOrg: intel.com

From: Björn Töpel <bjorn@kernel.org>
Date: Mon, 30 Nov 2026 13:37:33 +0100

> xdp_build_skb_from_zc() gives the skb head the frame size of the XSk
> buffer, and the skb shared info takes the end of it. A device may fill
> a single-buffer XSk frame to its end, so a long packet overwrites the
> shared info of the new skb with packet data. For example, with 4K
> chunks, MTU 3800, an xdp.frags program that returns XDP_PASS and a
> socket bound without XDP_USE_SG, a 3814 byte frame needs 256 + 3814 +
> 320 = 4390 bytes and gets 4096. The last patch of this series lets
> multi-buffer pools and bpf_xdp_adjust_tail() reach the end of the
> frame as well.
> 
> The copies of the head and of the fragments also round the length up
> to 16 bytes, and read and write past the end of the data.
> 
> Size the head from the data, and copy the exact length. A head that
> does not fit into a page of the system page pool, such as one that
> fills a whole 4K chunk, gets a kmalloc'd head from
> __netdev_alloc_skb() instead.
> 
> Reported by Clément Lecigne, and found again by an AI code review
> agent. Reproduced only with out-of-tree code: a test module, and the
> AF_XDP page-pool RFC on fbnic in QEMU.
> 
> Reported-by: Clément Lecigne <clecigne@google.com>
> Link: https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.com/
> Fixes: 560d958c6c68 ("xsk: add generic XSk &xdp_buff -> skb conversion")
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
>  net/core/xdp.c | 40 ++++++++++++++++++++++++++++------------
>  1 file changed, 28 insertions(+), 12 deletions(-)
> 
> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 1d679e8fd649..33a6740b411f 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -709,7 +709,7 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
>  		}
>  
>  		memcpy(page_address(page) + offset, skb_frag_address(frag),
> -		       LARGEST_ALIGN(len));
> +		       len);
>  		__skb_fill_page_desc_noacc(sinfo, i, page, offset, len);
>  
>  		tsize += truesize;
> @@ -723,6 +723,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
>  	return true;
>  }
>  
> +static struct sk_buff *xdp_zc_alloc_head(struct page_pool *pp,
> +					 struct net_device *dev, u32 size)
> +{
> +	u32 truesize = SKB_HEAD_ALIGN(size);
> +	struct sk_buff *skb;
> +	void *data;
> +
> +	if (truesize > PAGE_SIZE)
> +		return __netdev_alloc_skb(dev, size, GFP_ATOMIC | __GFP_NOWARN);
> +
> +	data = page_pool_dev_alloc_va(pp, &truesize);
> +	if (unlikely(!data))
> +		return NULL;
> +
> +	skb = napi_build_skb(data, truesize);
> +	if (unlikely(!skb))
> +		page_pool_free_va(pp, data, true);
> +
> +	return skb;
> +}
> +
>  /**
>   * xdp_build_skb_from_zc - create an skb from XSk &xdp_buff
>   * @xdp: source XSk buff
> @@ -730,7 +751,8 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
>   * Similar to xdp_build_skb_from_buff(), but for XSk frames. Allocate an skb
>   * head, new buffer for the head, copy the data and initialize the skb fields.
>   * If there are frags, allocate new buffers for them and copy.
> - * Buffers are allocated from the system percpu pools to try recycling them.
> + * Buffers are allocated from the system percpu pools to try recycling them,
> + * except a head that does not fit into a page.
>   * If new skb was built successfully, @xdp is returned to XSk pool's freelist.
>   * On error, it remains untouched and the caller must take care of this.
>   *
> @@ -738,33 +760,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
>   */
>  struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp)
>  {
> +	u32 size = xdp->data_end - xdp->data_hard_start;
>  	const struct xdp_rxq_info *rxq = xdp->rxq;
>  	u32 len = xdp->data_end - xdp->data_meta;
> -	u32 truesize = xdp->frame_sz;
>  	struct sk_buff *skb = NULL;
>  	struct page_pool *pp;
>  	int metalen;
> -	void *data;
>  
>  	if (!IS_ENABLED(CONFIG_PAGE_POOL))
>  		return NULL;
>  
>  	local_lock_nested_bh(&system_page_pool.bh_lock);
>  	pp = this_cpu_read(system_page_pool.pool);
> -	data = page_pool_dev_alloc_va(pp, &truesize);
> -	if (unlikely(!data))
> -		goto out;
>  
> -	skb = napi_build_skb(data, truesize);
> -	if (unlikely(!skb)) {
> -		page_pool_free_va(pp, data, true);
> +	skb = xdp_zc_alloc_head(pp, rxq->dev, size);
> +	if (unlikely(!skb))
>  		goto out;
> -	}
>  
>  	skb_mark_for_recycle(skb);

I'd move this call to the bottom of xdp_zc_alloc_head() -- kmalloc'd
skbs shouldn't be marked for PP recycling.

>  	skb_reserve(skb, xdp->data_meta - xdp->data_hard_start);
>  
> -	memcpy(__skb_put(skb, len), xdp->data_meta, LARGEST_ALIGN(len));
> +	memcpy(__skb_put(skb, len), xdp->data_meta, len);
>  
>  	metalen = xdp->data - xdp->data_meta;
>  	if (metalen > 0) {

Other than that:

Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>

The idea behind those LARGEST_ALIGN() was that I thought there would
always be some empty room after the frame -- like "who would like to
align chunks to less than 16"...

Thanks,
Olek
