Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057028;
	b=nefOkfMu6QPkA1g7KOfKkOIHryfgR/2c5a9MxmsNKEzqDtY8tRxWL/JcTXq+G5RfRoPO
	 C85uqypWXAWMboI1T9rKukQw3y18eqdlXtE2LahVZI9VNlKnqCoi2cFUOc/bk8mOMMHRz
	 sRz2418sLWhovbAUxzqMVuS2XmebuCmRJjhC4UDpINGq424fR1Jako9CyEH4b74wxTHHm
	 4v35VKSzkz/+1Aoo63rRSBdrigzwJOkPEtOEooXYeC0imRFNr0jCGmPhvxaEeWKdOzdnp
	 jERyO+RgRRWcqcNtTT0pfvqBkph720BAiEURkXlxGiJ7OFigOl8TFqy9bkMiqfkSIeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057028;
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
	bh=uSqsVs3dOQO+iWr9dDbGCENLyU/BMt4+D+XB2Wz0B+E=;
	b=mQXjwPcwDUPZJzKkSLKwpHWzPrh0RvKc5F+YVxHF6gn9kOFAgJk5XTWoz2WhNuppBSs1
	 0nkjQQsR3Jo6wDr25Xt45JhHe4/n8OTwwdQIF2HM/xmkeKjJxAfVjwaXQX9+EJ5zoIuSH
	 U/VIbsFxmUauj7kEx2otbwkwdaPyZuGwHuwWddc6qPb6q5XLoGKEEfP66/qvEdiZKFozV
	 Vi7FlkxR4DCfCEGfDwLlbtcjEypv4bLta52heio40s2sllRv3xf6ulOUdbJJKY3mu9jUD
	 vF+XZTPkYPc5GLguyBxzx8z2LYAYQeIKyT4hHv05xaSl9XelJrnLJZgtlQvhwPBMjiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KpGBRTkZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77284606A332;
	Mon, 30 Nov 2026 16:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77284606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KpGBRTkZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796057027; x=1827593027;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=uSqsVs3dOQO+iWr9dDbGCENLyU/BMt4+D+XB2Wz0B+E=;
  b=KpGBRTkZdqvJNlSoZTnSr5G1zGG8x9FvKUQROV2MZrwujL+vYVn58BrN
   z2vd+37e6Pnb/t2+KDDhvMODtd+3BHBYA8q/2jwqK/kIZ9jVUAVBStYPf
   q53oFYYwTAv2GKP6s9YDq/k8rNpYm2T1YlvyRF5ElNGYHDUalVGxp7nrY
   v061qYMIM8PfKqGwoFCx7ry+XvfTTlXxvh0Be7IPMaypRaHtmk4f1SB6O
   HE6InmA09FYRuJ1Dqve65W/0dJbrquW819lZIMxCntkU/tDCE5kSbmvR4
   +S3bwQkaHF16IZs4OWdSUg1zcQZPur5opan8v2KDB/Ae202ELP/hueO/K
   w==;
X-CSE-ConnectionGUID: rdcbq7XpR/6vUDZDFT0z+w==
X-CSE-MsgGUID: tbt3fKlzQmaGNrrirlYmJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4800754"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4800754"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:43:46 -0800
X-CSE-ConnectionGUID: YBYjdMECS1C+ctdpayys2Q==
X-CSE-MsgGUID: QOwhcl9rRpmtWw8dM1/zgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="14652420"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:43:46 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:43:45 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:43:45 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.26) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:43:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wTG1FJ/TncpNukMcOhlJoPkzrjAN+5FmjUGHavqWt5u4RJclf1r5ITYy1y+HR8SbSTQ4wI3MT5kK4oCTPCUvo7haJ6Wd3d0zOg+GBPzrZg5zpcLsK67z95GhDixHntPyjRRUl44dpcmBf7fprd4Mot4i3wURwqCz51nS1mjVzY/UqQOBWXfx3mmOeImEaPpD7AYCngv/sYbNhUQHxzwx2oo6awOAm3gTEqPizxSggIsc76W+ygnenU7jJzUot4oSCcpE4eU7JVUoJfxYvK7w3TWfQgGuczhBT5Mt+BaYM1VOnaixAeOoJcFunIwqbGtRxHXt5M4z/YaXyDUNtXpOKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uSqsVs3dOQO+iWr9dDbGCENLyU/BMt4+D+XB2Wz0B+E=;
 b=KGLbhucCN1x1hKP9zr33c1mRtu62eGacGnZNk+pPz8yVluccK6uBVtaxNsGkotbO5BB8z8FWkQddXAHO8UWrYk98H3Ker3UZ1b2hIfacaYbGnLHc8VYS89HRB9QfraruFUT49vhnyPp7WjES5eEmA6nDIxAEum/fIl1sWGfUd+C3uLuXQTkCUEVGwGsl6nWSKT47MQe5LXFh+zN0YSqfAUXqFVy7LpHliYHcIlG29dRlVIb5jJpopIl/KXeTDxErBLwUnZYNvWoohn/a+A4fppBuFrpVjSHqLP9PrtM06mqMy1LsSQ6WngRjoGnl0qM1v2WuWAgiHjAyROhrfUKI9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by SA1PR11MB7063.namprd11.prod.outlook.com (2603:10b6:806:2b5::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 16:43:42 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:43:42 +0000
Message-ID: <c1a0dd0a-cb8a-4411-b26a-14d6948e3331@intel.com>
Date: Mon, 30 Nov 2026 17:41:14 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/4] libeth: xsk: Count each XDP_TX buffer on its
 own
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
 <20261130123737.125432-2-bjorn@kernel.org>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261130123737.125432-2-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::14) To DS0PR11MB8718.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|SA1PR11MB7063:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c7c1e55-6a09-4b45-d755-08df4f01178a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|5023799004|4143699003|6133799003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 3+jfYK/cqjr9QSG5W5/vg798mDN1RDn4ZWnruHi3P1nDxI+aVdANEl4Qt89ilH0HoXDgPkFUOVkT5XctaGBzhOElAHsIuPBga482rECe1ohMsPurDt3cUdbDyXqWzWFxwCaGE+BmAddFAsY/zAYbNZKjJeaixoHXYoOHZm93bX/TkSBR13SZYeK58znyAsqfvmvCsadPZkeI0QLOHeBDTg9ovDypp6eyp4QCn6UciCb9vGSQ3tdCGMEbFfOVLZ5Se2KPSq8avb5A7qY5NmKzYIcWERT6qwYONg0UrfueqROPLKF5u0jbJXCDtlkKV8Z3FQB2PFFojN8G1h1Lri0twi82xsV/bmdB+l8OeCAX701AfhMU8yid+zMm8o3arSmN+oSKCBanr3BCIjS/ZBnXo4NWOwkZasKUvAc0kxR1ZhUU/AGNqz1Ik4jzt9ONeKTI/pXjNpXshicUSNUDICo1E54l7aOF6c6DtrgnI0EJd5OAwFt7ZBFeOdZdO1HOlGR9M/L68HPyLPes3yg7HJZLK/ry0ULPpVPgaoiUeQX+J2cE2l6CoPndSeBhmjebTqIeMYUh3y7OC/fmAxyW5CrFE/7x6rn62uy4TmQkcn7VJDSKbUDskie9hEYwfnO4l9G9I7vBjsaQaP0NdFAFhMP42BA0KSAxhOenSEAhVX/RoC0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB8718.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TDc3TU9ZRDZwckh6dWpiZHdVdmlaUEttdTZiUkZ0K2J4OXZGcnQwcFkrcC9Z?=
 =?utf-8?B?bGw0T0tUSnVJNUFDejRvT3EvaVpMMEM5c0Ztekx1ZHlNNW1qaUc2MmNkMmg0?=
 =?utf-8?B?RkliRjZDVkt0M0owODNjUFhhS0kxWDA1dmZvOThvbUJiQ09JaXEvTks2T0tB?=
 =?utf-8?B?dStEM1JQeXpYaUpscmh0TzkxeUtmaEo0TVQvV3hyeHYzenF4b0FxbVR2MDhS?=
 =?utf-8?B?MUhKM2FPNENJN1NMd0ZpbWVpc0ZDNVIwVVQzOWcyOW5RckduVU92b1BJQWxz?=
 =?utf-8?B?TDZkZDdBRyszTzhiK0pYbjZ2VklITnlKVHJYMUVtQlo3VW5MWFl0cEp2czBS?=
 =?utf-8?B?MFZ0ZG5nbFBDbmpNSWRiNW4rNWRZcVoxTFZ1Ykl6ejBWcTkwSkN0UkRSUmJs?=
 =?utf-8?B?RTFOMGlUbXRTUlF4VVZuRmQ4b1Fsdmh4VldrbVJSdkFXTUhKalZsOW9NUExP?=
 =?utf-8?B?MnlRdk91ZFVzU1ZLYm9CUkVMMkxackpLeFZzUG1zMlUyYis0MUUwRFFVdWVE?=
 =?utf-8?B?aWppUmhVSDZFbGhMNG5yWTdyZXkzSjhaVWVXUnZpanBvMWlxU3FyVDN4ZWpu?=
 =?utf-8?B?M3VlUjlBQlhKaVVTdmp0ZU5aZ3FobnE3OUovbkhwS3FzNnF5TEVyeUFLOW5N?=
 =?utf-8?B?dEEwUGdPL3k3SlZZOVZqYnBvTUlFYWlEdm92MDljSUEwQ1RTS08wNHJYNXFS?=
 =?utf-8?B?ajI2Yy8wQnBEMUxLZFFoQmhXQStMYU5jRGFDQTczSFhFU2lzUW1iVll5TzBu?=
 =?utf-8?B?Z1E3UloyNjRMWWQ1OHVnZGE4ejZZUTRyU0RTNS8rN3hCdW9vbHdDajZ5N01I?=
 =?utf-8?B?eHdxelhocG9QV0FhMWtkVm5PWUczbDUybHF0eE1ZUlVNME1TUmRYM216MkJY?=
 =?utf-8?B?YTZBNjZ2SnlrQlV1LyttRHNPZ3pOc21SSG9tVkNvSThkczhTQjJpY1lDVUJ2?=
 =?utf-8?B?VndsMm1rbE11ZHMweFNhLzBaZGNnWGluZlZ5TUw1L2wrek5EeFZoaENaV1lT?=
 =?utf-8?B?aDYyQTFGK2F1Z2JRWElkTEswYTBtOURjOVV6bytleHpSNzJUN2VlNDdkRjlu?=
 =?utf-8?B?aXd0NXRuWHJPckFwUFFCZWRxUVdKUjdyN3BEMHlyeGhCRHp3T3NrUS9Ma1ND?=
 =?utf-8?B?WG9wMUVDY0FXVE5ad0ROdGhHc1VmdUxoemVuTm0xOFpuOXgyWmM2RzY0bFFK?=
 =?utf-8?B?MTJmWmxVQmxXalIvdjBBMkVMN1h4aitBaEVFeDAreDczZkFJeGI3UWlHeFBL?=
 =?utf-8?B?UEZXVzZoZ1NtRWt2U1BVZEswMFRJSkxpR00zdXBieUtyRmRGRzk4RFMyb0I4?=
 =?utf-8?B?WUhQN2Znb3lOM05LVWFZMjJQc1d0WjVBOEJOSGxtSnNqV3BRRmowa0lTV29Y?=
 =?utf-8?B?MDZoYVp0L0lHNFE3MElROUM3bm0rU3VEcVdKVDI5VVhPOEJJMytOUkFHdytD?=
 =?utf-8?B?RFZiTWJIdnpoSmlRM3g4aHczYTNvMDdUcVBHQlJjRTdwWW5yeGpsSlNGSDQw?=
 =?utf-8?B?Zkd6cGdKcDJQUmtVOGxrTWxZVnBId0YwVVR4ZlM2anZHQ2xucllLSnlHRkdz?=
 =?utf-8?B?RlNSN0pvd2JmRVhwOElkSTdYZlVVMjN6RmpXQ1BRbklxWVdtVFZxNnd2eTQz?=
 =?utf-8?B?dk5OVXZHSVVzWnd5VkdsVFpnQjBaVlI0V2hRSUFNdENxa2s4NjV5K1NIcnFm?=
 =?utf-8?B?UTlRUStSdGtLNm1HSHlURW5RTzlxeWtCSmFzdFNjcG5qNElBWTJYemxTZkR6?=
 =?utf-8?B?bkVGR3gyc3hEWkZUNDZCVlFySnhGQmtURFgwRzBBbFBEM2QwZlY3UExyOFh2?=
 =?utf-8?B?OGc0NC9UcXgwcmJNNmxaNllieDJ3RU5TelBHQURWbkdNOXNVOVprMWM3Qm1P?=
 =?utf-8?B?SWU3cGJWSEROL2M3aHowNWhWOEl5b0pFSENNa05yMWFkOTBUVGNLZWpzM0d0?=
 =?utf-8?B?d3l3SXpiWHlNL2VnV3dqa2hUNlUyRGYwVHFqVU9NNVhtYkhOQlN5YWZGTHgx?=
 =?utf-8?B?THNtdmcyUFFDRUJCYmQxeitPcjAvL09jd1JPWjlPVDZ0UXVTdktjTjlPNWpp?=
 =?utf-8?B?UGtkcGVnOU5EWFRDMUlNSnJmZUttc1dHcHJ6Y0hSS1JtMG5iZFBKdTZYMUFo?=
 =?utf-8?B?NmVDWEhPVVNHTmZmbVdYb1RycFY4VGNBVmR3RkovSEdXNkF1U3ZXTnIzSEJl?=
 =?utf-8?B?MmJKUVJYeEk4a3lVMFdVQXlwdGg0cHowNTRWcHJmRmswNTN6VEJMcm9RVmxs?=
 =?utf-8?B?WUxUcHVMeWpTaDNEZGEzVk5BTE13aytEeG5tYVVoNWh6RkdCMFg1ZFA5WGJX?=
 =?utf-8?B?ZEZFVDZ0SWJiakNPTjQvSGVMaWxYS09EeitDSDZvM1V0anoxeHpLcnI3WmJa?=
 =?utf-8?Q?KRl8xa8dz3e/6FeQ=3D?=
X-Exchange-RoutingPolicyChecked: E5AZF3BTV6D1kbhRKJB/KMdkstifi7FbHMBTTBbOOUbgkolr7vJwphC5sPyneN4Y12AwiuuqNcuU7FW1KFqROvPH3ZFj7PWJlU7gsHb9goPujdl2SRxvWeGM67Kxz/mHibBlTU1UwTYTbHiQ3LhAMuL9IXBLe9hJpAmQi2Tpkk4/0ZfsbbIE4CtOTd8dGxXZjJIKOX8YHVEWKvKSEHW53AiWW6dLIqpuKK36JVuRgsWYFcgiaqYc7QPspOBXj8ymsaU/tp36dHdlHVlIGLwOgIjRq+cmQ/O5jWWrnn156W0a1VoO82qxkRtPWE3qToF46Y5da1vObcdmdX4P55tKjQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c7c1e55-6a09-4b45-d755-08df4f01178a
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:43:42.2215
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MEet2DbC87TMxaJSnrOp155nfYBoLZ/Kc+yWdUJzWXLyqzoSMr/GIjC3NKrj+LnIROKc60udKsCW5ZJpP+l5mBFqBPnnoD3g/JAG6JnPJbc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB7063
X-OriginatorOrg: intel.com

From: Björn Töpel <bjorn@kernel.org>
Date: Mon, 30 Nov 2026 13:37:32 +0100

> libeth takes the number of buffers of an XSk XDP_TX frame from its
> shared info, and reports that many completed buffers to the driver. It
> reads the shared info when it flushes the bulk, not when it queues the
> frame. The shared info of a zero-copy buffer lives in the UMEM, which
> userspace may write at any time, so a rewritten count makes libeth
> report a wrong number. Once the last patch of this series moves the
> shared info into the buffer pool, the next multi-buffer frame of the
> same poll can overwrite it before the flush.
> 
> A wrong number breaks the in-flight count of XDP_TX buffers that idpf
> keeps on its XSk queues, and idpf may then complete XDP_TX buffers as
> XSk xmit frames.
> 
> Make libeth count each buffer on its own SQE. Head and fragments each
> count one completed buffer, and the head counts the packet. Stats stay
> the same for frames sent in full.
> 
> Found by an AI agent while reviewing this code. Not triggered at
> runtime.
> 
> Fixes: b3ad8450b4dc ("libeth: xsk: add XSk XDP_TX sending helpers")
> Signed-off-by: Björn Töpel <bjorn@kernel.org>

Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>

Thanks!
Olek
